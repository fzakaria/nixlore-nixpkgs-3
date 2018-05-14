From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: documentation: `<name>` for submodule appears to be wrongly encoded in options list.
Date: Mon, 14 May 2018 00:34:18 +0000
Message-ID: <40463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40463
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.nix.samueldr.com/nixos/2018-05-10#1196841
```
12:07 <gchristensen> samueldr: check out the description of https://nixos.org/nixos/options.html#security.acme.certs.%3Cname%3E.domain 
```
This is visible in all

 * Manual entry `Default: "&lt;name&gt;"`
 * [Website](https://nixos.org/nixos/manual/options.html#opt-security.acme.certs)
 * Local manual build
 * [Website options list](https://nixos.org/nixos/options.html#security.acme.certs.%3Cname%3E.domain)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40463
