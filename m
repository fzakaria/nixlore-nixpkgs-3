From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualbox: fails to start, Qt error
Date: Tue, 06 Aug 2019 11:46:54 +0000
Message-ID: <66200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66200
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Cannot start Virtualbox:

```
août 06 13:41:06 nixpsla virtualbox.desktop[2469]: Qt WARNING: Could not find the Qt platform plugin "xcb" in ""
août 06 13:41:06 nixpsla virtualbox.desktop[2469]: Qt FATAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Open virtualbox

**Expected behavior**



Virtualbox should start

**Additional context**


I saw this mentioned here: https://github.com/NixOS/nixpkgs/issues/65448#issuecomment-515971498

But the related fixes have been pushed to master a week ago, I think?

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.21, NixOS, 19.09pre187507.525eaf407d4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre187507.525eaf407d4, home-manager, nixos-hardware"`
 - channels(stanislas): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66200
