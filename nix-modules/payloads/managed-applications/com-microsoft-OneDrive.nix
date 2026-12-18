# Auto-generated from ProfileManifests: com.microsoft.OneDrive.plist
# Domain: com.microsoft.OneDrive
# Title: Microsoft OneDrive (Standalone)
# Platforms: macOS
# Unique: yes
# Targets: system, user

{ lib, ... }:

with lib;

let
  payloadModule = {
    options = {
      enable = lib.mkEnableOption "Microsoft OneDrive (Standalone)";

      _domain = lib.mkOption {
        internal = true;
        type = lib.types.str;
        default = "com.microsoft.OneDrive";
        description = "The payload domain (PayloadType) for this manifest.";
      };

      _unique = lib.mkOption {
        internal = true;
        type = lib.types.bool;
        default = true;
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
        default = [ "system" "user" ];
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
        default = [ "PFC_SegmentedControl_0" "OpenAtLogin" "HideDockIcon" "DisableTutorial" "DisableFREAnimation" "DisableFirstDeleteDialog" "DefaultFolder" "DisableAutoConfig" "DefaultToBusinessFRE" "EnableSyncAdminReports" "EnableAllOcsiClients" "DisablePersonalSync" "EnableAddAccounts" "BlockExternalSync" "AllowTenantList" "BlockTenantList" "FilesOnDemandEnabled" "HydrationDisallowedApps" "IsHydrationToastAllowed" "DisableHydrationToast" "EnableODIgnore" "EnableODIgnoreFolders" "DisableDefaultODIgnoreList" "DisableChangesToODIgnoreList" "LocalMassDeleteFileDeleteThreshold" "AddedFolderHardDeleteOnUnmount" "AddedFolderUnmountOnPermissionsLoss" "AutomaticUploadBandwidthPercentage" "UploadBandwidthLimited" "DownloadBandwidthLimited" "MinDiskSpaceLimitInMB" "WarningMinDiskSpaceLimitInMB" "KFMOptInWithWizard" "KFMSilentOptIn" "KFMSilentOptInDesktop" "KFMSilentOptInDocuments" "KFMSilentOptInWithNotification" "KFMBlockOptIn" "KFMBlockOptOut" "SharePointOnPremFrontDoorUrl" "SharePointOnPremTenantName" "SharePointOnPremPrioritizationPolicy" ];
        description = "Payload keys of this manifest, used to detect legacy flat syntax.";
      };

      _keyRenames = lib.mkOption {
        internal = true;
        type = lib.types.attrs;
        default = { };
        description = "Plist key names of options whose Nix name was sanitized.";
      };

      PFC_SegmentedControl_0 = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
      };

      OpenAtLogin = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, OneDrive starts automatically when the user logs in. Deprecated: use a Managed Login Items (com.apple.servicemanagement) payload for OneDrive's background services instead.";
      };

      HideDockIcon = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, the OneDrive Dock icon is hidden even while the app is running.";
      };

      DisableTutorial = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, the tutorial isn't shown to users after they set up OneDrive.";
      };

      DisableFREAnimation = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "If set to 1, animations aren't shown during OneDrive Setup.";
      };

      DisableFirstDeleteDialog = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "If set to 1, users don't see the \"Deleted files are removed everywhere\" reminder when they delete files locally (\"Deleted files are removed for everyone\" for synced team sites).";
      };

      DefaultFolder = lib.mkOption {
        type = types.nullOr (types.submodule {
          options = {
            Path = lib.mkOption {
              type = types.nullOr (types.str);
              default = null;
              description = "The default location of the OneDrive folder. Use ~/ for the user's home directory.";
            };
            TenantId = lib.mkOption {
              type = types.nullOr (types.str);
              default = null;
              description = "The ID of the tenant the default folder location applies to.";
            };
          };
        });
        default = null;
        description = "The default location of the OneDrive folder for the specified organization. The path is created if it doesn't already exist.";
      };

      DisableAutoConfig = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "If set to 1, the sync app is prevented from signing in automatically with an existing Microsoft Entra credential that is available to Microsoft applications.";
      };

      DefaultToBusinessFRE = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, setup defaults to a work or school account instead of a personal account.";
      };

      EnableSyncAdminReports = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "If set to 1, the sync app reports device and health data for the sync admin reports in the Apps Admin Center. Must be set on every device you want reports from.";
      };

      EnableAllOcsiClients = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "Lets multiple users of the Office desktop apps edit an Office file stored in OneDrive at the same time, and lets users share files from the Office desktop apps.";
      };

      DisablePersonalSync = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, users can't sign in to or sync personal OneDrive accounts. Users already syncing a personal account are signed out.";
      };

      EnableAddAccounts = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, users can add accounts to OneDrive.";
      };

      BlockExternalSync = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, users can't sync OneDrive and SharePoint libraries and folders shared from other organizations.";
      };

      AllowTenantList = lib.mkOption {
        type = types.nullOr (types.submodule {
          options = {
            __key__ = lib.mkOption {
              type = types.nullOr (types.str);
              default = null;
              description = "Tenant ID";
            };
            __value__ = lib.mkOption {
              type = types.nullOr (types.bool);
              default = null;
              description = "Allow";
            };
          };
        });
        default = null;
        description = "Only accounts from the listed tenant IDs, with the value set to true, can sync. Takes priority over Blocked Tenants: don't configure both.";
      };

      BlockTenantList = lib.mkOption {
        type = types.nullOr (types.submodule {
          options = {
            __key__ = lib.mkOption {
              type = types.nullOr (types.str);
              default = null;
              description = "Tenant ID";
            };
            __value__ = lib.mkOption {
              type = types.nullOr (types.bool);
              default = null;
              description = "Block";
            };
          };
        });
        default = null;
        description = "Accounts from the listed tenant IDs, with the value set to true, can't sync. Has no effect if Allowed Tenants is configured: don't configure both.";
      };

      FilesOnDemandEnabled = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, new users who set up the sync app download online-only files by default. If false, Files On-Demand is disabled and users can't turn it on.";
      };

      HydrationDisallowedApps = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "JSON array of apps that can't automatically download online-only files. ApplicationId is the BSD process name or the bundle display name. MaxBundleVersion and MaxBuildVersion are the highest versions of the app that are blocked.";
      };

      IsHydrationToastAllowed = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If false, no notification appears when an app causes file contents to be downloaded.";
      };

      DisableHydrationToast = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, no notification appears when an app causes file contents to be downloaded.";
      };

      EnableODIgnore = lib.mkOption {
        type = types.nullOr (types.listOf (types.str));
        default = null;
        description = "Keywords for files the sync app doesn't upload. Use complete names such as setup.exe, or * as a wildcard, such as *.pst. Not case-sensitive.";
      };

      EnableODIgnoreFolders = lib.mkOption {
        type = types.nullOr (types.listOf (types.str));
        default = null;
        description = "Complete names of folders the sync app doesn't upload. Not case-sensitive. Wildcards aren't supported. Restart the sync app after changing this setting.";
      };

      DisableDefaultODIgnoreList = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, Microsoft's default list of excluded file extensions and folder names isn't applied. Applies to work or school accounts only. Restart the sync app after changing this setting.";
      };

      DisableChangesToODIgnoreList = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, users can't add or remove upload exclusions in OneDrive settings. Applies to work or school accounts only. Restart the sync app after changing this setting.";
      };

      LocalMassDeleteFileDeleteThreshold = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "Number of files a user can delete from a local OneDrive folder before they're notified that the files will also be deleted from the cloud.";
      };

      AddedFolderHardDeleteOnUnmount = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, the contents of an Added Folder are permanently deleted when it is unmounted. Otherwise they're moved to the Trash.";
      };

      AddedFolderUnmountOnPermissionsLoss = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, an Added Folder and its contents are permanently deleted when the user loses permission to it. Otherwise the folder is marked in error and the user is prompted to remove it.";
      };

      AutomaticUploadBandwidthPercentage = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "Percentage of the available bandwidth the sync app can use for uploading files.";
      };

      UploadBandwidthLimited = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "Maximum upload throughput rate the sync app can use.";
      };

      DownloadBandwidthLimited = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "Maximum download throughput rate the sync app can use.";
      };

      MinDiskSpaceLimitInMB = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "The sync app stops downloading files when available disk space falls below this amount, and prompts users to free up space.";
      };

      WarningMinDiskSpaceLimitInMB = lib.mkOption {
        type = types.nullOr (types.int);
        default = null;
        description = "Users are warned when a download leaves them with less than this amount of available disk space.";
      };

      KFMOptInWithWizard = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "Tenant ID. Users syncing OneDrive see a wizard that prompts them to move their Desktop and Documents folders to OneDrive.";
      };

      KFMSilentOptIn = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "Tenant ID. Moves the users' Desktop and Documents folders to OneDrive without user interaction. Use the Desktop and Documents settings below to move only one of them.";
      };

      KFMSilentOptInDesktop = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, the Desktop folder is moved by Silently Back Up Folders.";
      };

      KFMSilentOptInDocuments = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, the Documents folder is moved by Silently Back Up Folders.";
      };

      KFMSilentOptInWithNotification = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, users are notified after their folders are moved by Silently Back Up Folders.";
      };

      KFMBlockOptIn = lib.mkOption {
        type = types.nullOr (types.enum [ 0 1 2 ]);
        default = null;
        description = "Prevents users from moving their Desktop and Documents folders to any OneDrive account. Has no effect if Prompt Users to Back Up Folders or Silently Back Up Folders is configured.";
      };

      KFMBlockOptOut = lib.mkOption {
        type = types.nullOr (types.bool);
        default = null;
        description = "If true, users must keep their Desktop and Documents folders backed up to OneDrive.";
      };

      SharePointOnPremFrontDoorUrl = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "URL of the on-premises SharePoint Server 2019 that the sync app authenticates and syncs against.";
      };

      SharePointOnPremTenantName = lib.mkOption {
        type = types.nullOr (types.str);
        default = null;
        description = "Name used for the folder that syncs SharePoint Server files (OneDrive – TenantName). If not set, the first segment of the SharePoint Server URL is used.";
      };

      SharePointOnPremPrioritizationPolicy = lib.mkOption {
        type = types.nullOr (types.enum [ 0 1 ]);
        default = null;
        description = "In hybrid setups where the account is the same for SharePoint Server and SharePoint in Microsoft 365, which one the sync app sets up first.";
      };

    };
  };
in
{
  options.payloads."managed-applications-com-microsoft-OneDrive" = lib.mkOption {
    type = types.attrsOf (types.submodule payloadModule);
    default = { };
    description = "Microsoft OneDrive (Standalone) (com.microsoft.OneDrive) payload instances, keyed by instance name. Use \"default\" if you only need one.";
  };
}