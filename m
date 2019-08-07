From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Network problems after resume from Suspend to ram
Date: Wed, 07 Aug 2019 11:47:28 +0000
Message-ID: <66268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66268
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When my PC wakes up from suspend to ram, the network device doesn't get a IP address sometimes (maybe 30-50%)

**To Reproduce**
1. systemctl suspend
2. wake up

**Expected behavior**
Get reconnected and the assigned IP Address.

**Additional context**
it's a Thinkpad T450s with Dockingstation.

**Workaround**
remove laptop from dockingstation (maybe closed so that it suspends) put it back in

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173147.77295b0bd26 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(black): `"nixos-19.03.173147.77295b0bd26"`
 - channels(root): `"nixos-19.03.173147.77295b0bd26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66268
