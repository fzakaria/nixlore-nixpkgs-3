From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ntlm-auth: 1.0.3 -> 1.4.0 to fix build
Date: Sat, 28 Mar 2020 02:00:02 +0000
Message-ID: <83560.c605378644@nixpkgs.nixlore.dev>
In-Reply-To: <83560@nixpkgs.nixlore.dev>
References: <83560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83560#issuecomment-605378644
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[9 built (1 failed), 5 copied (0.1 MiB), 0.1 MiB DL]
error: build of '/nix/store/fkxj9jzlxkm5jrhm3sqfmjc46xgzpy0w-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83560
1 package marked as broken and skipped:
python27Packages.resampy

1 package failed to build:
fluidasserts

12 package built:
python27Packages.IBMQuantumExperience python27Packages.ntlm-auth python27Packages.pywinrm python27Packages.requests_ntlm python37Packages.IBMQuantumExperience python37Packages.ntlm-auth python37Packages.pywinrm python37Packages.qiskit-ibmq-provider python37Packages.requests_ntlm python38Packages.IBMQuantumExperience python38Packages.ntlm-auth python38Packages.requests_ntlm
```
`fluidasserts` appears to be broken on master due to unrelated `protobuf` issues.
