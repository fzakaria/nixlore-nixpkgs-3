From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CrashPlan service unable to backup
Date: Thu, 07 Dec 2017 06:31:26 +0000
Message-ID: <32401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32401
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
CrashPlan has stopped renewing home subscriptions, [forcing crashplan for home users to either upgrade to crashplan for small business or change to another backup service][1].
Crashplan for small business seems to be incompatible with the old crashplan backup engine.
The remaining crashplan for home accounts can be active until October 23, 2018, so we should maintain the current version for anybody using it, and we should make the new version avaliable too.

[New version setup instructions][2]
[New version requeriments][3]
[New version detailed linux setup][4]


[1]:https://www.crashplan.com/en-us/consumer/nextsteps/
[2]:https://support.code42.com/Administrator/Small_Business/Get_started_with_CrashPlan_for_Small_Business/Set_up_CrashPlan_for_Small_Business
[3]:https://support.code42.com/Administrator/Small_Business/Get_started_with_CrashPlan_for_Small_Business/CrashPlan_for_Small_Business_requirements
[4]:https://support.code42.com/CrashPlan/6/Get_started/Install_the_Code42_app#Linux

### Steps to reproduce

1 - Have a CrashPlan for small business account
2 - Install the crashplan service
3 - Open the crashplan application 
4 - Be unable to insert license key

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.67, NixOS, 18.03pre-git (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.03.1947.d77e0969a78"`
 - nixpkgs: `/nix/store/gn305q15l2sbr82p06qz5ray53s5ji9n-master.tar.gz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32401
