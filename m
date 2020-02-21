From: "despresc" <despresc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity fails when using the b2 backend due to unmet dependency
Date: Fri, 21 Feb 2020 02:39:35 +0000
Message-ID: <80684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80684
X-GitHub-Login: despresc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
 Attempting to use the `b2` backend of `duplicity` now results in the error:
```
BackendException: B2 backend requires B2 Python SDK (pip install b2sdk)
```

I assume this is related to the recent merge of  #76988. This seems to require #78116?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.20, NixOS, 20.09pre213994.e2b4abe3c8f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre213994.e2b4abe3c8f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80684
