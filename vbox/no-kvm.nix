# See https://github.com/NixOS/nixpkgs/issues/67079
final: prev:
    let
        runInLinuxVMNoKVM = drv: final.lib.overrideDerivation (final.vmTools.runInLinuxVM drv) (_: { requiredSystemFeatures = []; });
        modifiedVmTools = prev.vmTools // { runInLinuxVM = runInLinuxVMNoKVM; };
    in
    {
        make-disk-image = prev.make-disk-image.override { vmTools = modifiedVmTools; };
    }
