From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: Remove last reference of now-removed stdenv.isCross
Date: Sun, 26 Aug 2018 17:04:20 +0000
Message-ID: <44576.c416053236@nixpkgs.nixlore.dev>
In-Reply-To: <44576@nixpkgs.nixlore.dev>
References: <44576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44576#issuecomment-416053236
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To those who didn't get this fix yet searching for the error it throws:
```
error: attribute 'isCross' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/boot/stage-1.nix:182:27
```
