unit TBS;

interface

uses
  WinApi.Windows;

const
  TBS_CONTEXT_VERSION_ONE = 1;

  TBS_COMMAND_PRIORITY_LOW     = 100;
  TBS_COMMAND_PRIORITY_NORMAL  = 200;
  TBS_COMMAND_PRIORITY_HIGH    = 300;
  TBS_COMMAND_PRIORITY_SYSTEM  = 400;
  TBS_COMMAND_PRIORITY_MAX     = $80000000;

  TBS_COMMAND_LOCALITY_ZERO  = 0;
  TBS_COMMAND_LOCALITY_ONE   = 1;
  TBS_COMMAND_LOCALITY_TWO   = 2;
  TBS_COMMAND_LOCALITY_THREE = 3;
  TBS_COMMAND_LOCALITY_FOUR  = 4;

  TBS_SUCCESS = 0;

  TBS_IN_OUT_BUF_SIZE_MAX = (256*1024);

  TBS_OWNERAUTH_TYPE_FULL        = 1;
  TBS_OWNERAUTH_TYPE_ADMIN       = 2;
  TBS_OWNERAUTH_TYPE_USER        = 3;
  TBS_OWNERAUTH_TYPE_ENDORSEMENT = 4;

  //
  // TPM 2.0 OwnerAuth types
  //
  TBS_OWNERAUTH_TYPE_ENDORSEMENT_20 = 12;
  TBS_OWNERAUTH_TYPE_STORAGE_20     = 13;

  type
    TBS_BOOL             = BOOL;
    TBS_COMMAND_PRIORITY = UINT32;
    TBS_COMMAND_LOCALITY = UINT32;
    TBS_OWNERAUTH_TYPE   = UINT32;
    TBS_HANDLE           = UINT32;
    TBS_RESULT           = UINT32;

    PTBS_HCONTEXT = ^TBS_HCONTEXT;
    TBS_HCONTEXT  = Pointer;

    PCTBS_CONTEXT_PARAMS = ^tdTBS_CONTEXT_PARAMS;
    tdTBS_CONTEXT_PARAMS = record
      Version: UInt32;
    end;

function Tbsi_Context_Create(pContextParams: PCTBS_CONTEXT_PARAMS;  out phContext: PTBS_HCONTEXT): TBS_RESULT; stdcall;
function Tbsi_Tpm_Vendor_Maintenance_Mode(pContextParams: PCTBS_CONTEXT_PARAMS; out  phContext: PTBS_HCONTEXT): TBS_RESULT; stdcall;
function Tbsip_Context_Close(hContext: TBS_HCONTEXT): TBS_RESULT; stdcall;

implementation

function Tbsi_Context_Create(pContextParams: PCTBS_CONTEXT_PARAMS;  out phContext: PTBS_HCONTEXT): TBS_RESULT; external 'Tbs.dll' name 'Tbsi_Context_Create';
function Tbsi_Tpm_Vendor_Maintenance_Mode(pContextParams: PCTBS_CONTEXT_PARAMS; out  phContext: PTBS_HCONTEXT): TBS_RESULT;  external 'Tbs.dll' name 'Tbsi_Tpm_Vendor_Maintenance_Mode';
function Tbsip_Context_Close(hContext: TBS_HCONTEXT): TBS_RESULT; external 'Tbs.dll' name 'Tbsip_Context_Close';
end.
