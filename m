From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: 2.2.7 -> 2.4.0
Date: Tue, 01 Aug 2017 11:53:46 +0000
Message-ID: <27832.c319348937@nixpkgs.nixlore.dev>
In-Reply-To: <27832@nixpkgs.nixlore.dev>
References: <27832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27832#issuecomment-319348937
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qt plugin issue is not related to this update:

```bash
$ NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/nixos-unstable.tar.gz  nix-shell -p wireshark --command wireshark
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
```
