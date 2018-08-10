From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdirsyncer: fails due to click-log
Date: Fri, 10 Aug 2018 05:45:36 +0000
Message-ID: <44856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44856
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Processing ./vdirsyncer-0.17.0a2-py2.py3-none-linux_x86_64.whl
Requirement already satisfied: atomicwrites>=0.1.7 in /nix/store/vf7smgsf57mvbfkywbz7vfshwnay08vn-python3.6-atomicwrites-1.1.5/lib/python3.6/site-packages (from vdirsyncer==0.17.0a2) (1.1.5)
Collecting click-log<0.3.0,>=0.2.0 (from vdirsyncer==0.17.0a2)
  Could not find a version that satisfies the requirement click-log<0.3.0,>=0.2.0 (from vdirsyncer==0.17.0a2) (from versions: )
No matching distribution found for click-log<0.3.0,>=0.2.0 (from vdirsyncer==0.17.0a2)
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.54, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(philipp): `"nixpkgs-18.09pre146471.d7d31fea7e7"`
 - channels(root): `"nixos-18.09pre147850.2428f5dda13"`
 - nixpkgs: `/home/philipp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44856
