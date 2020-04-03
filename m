From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vsftpd: mistake in module help text. 'sslEnable' doesn't exist
Date: Fri, 03 Apr 2020 13:51:11 +0000
Message-ID: <84188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84188
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description of `services.vsftpd.forceLocalDataSSL` states:
'Only applies if `sslEnable` is true.'... 
But there is no `sslEnable` option in this module

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.24, NixOS, 19.09.2284.bf7c0f0461e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2284.bf7c0f0461e, nixos-hardware, unstable-20.09pre213994.e2b4abe3c8f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - services.vsftpd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84188
