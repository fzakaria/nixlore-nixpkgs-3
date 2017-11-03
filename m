From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Curious nix version-dependent evaluation problem
Date: Fri, 03 Nov 2017 10:35:08 +0000
Message-ID: <31179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31179
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my other Arch machine (still) running Nix 1.11.7, running `nix-env -f . -qaP > /dev/null` gives:
````
error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /home/tmtynkky/opt/nixpkgs/pkgs/os-specific/linux/bcc/default.nix:29:27
````
1.11.15 is fine with that file.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.53-1-lts, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.7`
 - channels(tmtynkky): `"nixpkgs-18.03pre119009.6d1317ab31"`
 - nixpkgs: `/home/tmtynkky/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31179
