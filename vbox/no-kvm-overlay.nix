# See https://github.com/NixOS/nixpkgs/issues/67079
final: prev:
    let
        runInLinuxVMNoKVM = drv: final.lib.overrideDerivation (final.vmTools.runInLinuxVM drv) (_: { requiredSystemFeatures = []; });
    in
    {
        vmTools = prev.vmTools // { runInLinuxVM = runInLinuxVMNoKVM; };
    }
