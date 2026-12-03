# Auto-generated from ProfileManifests: com.apple.systempolicy.rule.plist
# Domain: com.apple.systempolicy.rule
# Title: System Policy Rule
# Platforms: macOS
# Unique: no
# Targets: system

{ lib, ... }:

with lib;

let
  payloadModule = {
    options = {
      enable = lib.mkEnableOption "System Policy Rule";

      _domain = lib.mkOption {
        internal = true;
        type = lib.types.str;
        default = "com.apple.systempolicy.rule";
        description = "The payload domain (PayloadType) for this manifest.";
      };

      _unique = lib.mkOption {
        internal = true;
        type = lib.types.bool;
        default = false;
        description = "Whether only one instance of this payload is allowed per profile.";
      };

      _displayName = lib.mkOption {
        internal = true;
        type = lib.types.nullOr lib.types.str;
        default = null;
        description = "PayloadDisplayName for this instance. Defaults to the domain.";
      };

      _targets = lib.mkOption {
        internal = true;
        type = lib.types.listOf (lib.types.enum [ "system" "user" ]);
        default = [ "system" ];
        description = "Profile scopes this payload may be installed into (pfm_targets).";
      };

      _platforms = lib.mkOption {
        internal = true;
        type = lib.types.listOf lib.types.str;
        default = [ "macOS" ];
        description = "Supported Apple platforms (pfm_platforms).";
      };

      _keyPlatforms = lib.mkOption {
        internal = true;
        type = lib.types.listOf lib.types.attrs;
        default = [ ];
        description = "Keys restricted to a subset of the manifest's platforms (key-level pfm_platforms).";
      };

      _allowUnsupportedPlatform = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = "Emit this instance even if its manifest says the target platform does not support it or some of its keys. Produces a warning instead of an error.";
      };

      _scope = lib.mkOption {
        type = lib.types.nullOr (lib.types.enum [ "User" "System" ]);
        default = null;
        description = "Force this instance into a specific profile scope, overriding pfm_targets.";
      };

      _keyNames = lib.mkOption {
        internal = true;
        type = lib.types.listOf lib.types.str;
        default = [ "Requirement" "Comment" "Priority" "Expiration" "OperationType" "LeafCertificate" ];
        description = "Payload keys of this manifest, used to detect legacy flat syntax.";
      };

      _keyRenames = lib.mkOption {
        internal = true;
        type = lib.types.attrs;
        default = { };
        description = "Plist key names of options whose Nix name was sanitized.";
      };

      Requirement = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "The policy requirement. This key must follow the syntax described in Code Signing Requirement Language (https://developer.apple.com/library/archive/documentation/Security/Conceptual/CodeSigningGuide/RequirementLang/RequirementLang.html#//apple_ref/doc/uid/TP40005929-CH5).";
      };

      Comment = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "This string appears in the System Policy UI. If it's missing, the device enters 'PayloadDisplayName' or 'PayloadDescription' into this field before adding the rule to the System Policy database.";
      };

      Priority = lib.mkOption {
        type = types.nullOr (types.float);
        default = null;
        description = "The rule's priority.";
      };

      Expiration = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "The expiration date for rules being processed.";
      };

      OperationType = lib.mkOption {
        type = types.nullOr (types.enum [ "operation:execute" "operation:install" "operation:lsopen" ]);
        default = null;
        description = "The type of operation.";
      };

      LeafCertificate = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "The single leaf certificate for the app that's in the allow list.";
      };

    };
  };
in
{
  options.payloads."apple-com-apple-systempolicy-rule" = lib.mkOption {
    type = types.attrsOf (types.submodule payloadModule);
    default = { };
    description = "System Policy Rule (com.apple.systempolicy.rule) payload instances, keyed by instance name. Use \"default\" if you only need one.";
  };
}