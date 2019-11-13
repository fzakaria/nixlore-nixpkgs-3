From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwallet complain about pinetry not installed when trying to open it
Date: Wed, 13 Nov 2019 10:49:11 +0000
Message-ID: <73332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73332
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to open kwallet instead a dialouge pop up that complain about pinetry not installed
Of note that I have `programs.gnupg.agent.enable=true`


**Expected behavior**
kwallet open up as normal and give me the password

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.21, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20191022_9cac895`
 - channels(root): `"nur, nixos-20.03pre200231.7827d3f4497, home-manager"`
 - channels(paki): `"nixos-20.03pre196201.07d4df59626"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  -programs.gnupg.agent
  -services.xserver.plasma5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73332
