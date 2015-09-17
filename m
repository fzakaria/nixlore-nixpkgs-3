From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jitsi: patch RPATHs for missing libraries
Date: Thu, 17 Sep 2015 19:34:42 +0000
Message-ID: <9785.c141202245@nixpkgs.nixlore.dev>
In-Reply-To: <9785@nixpkgs.nixlore.dev>
References: <9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9785#issuecomment-141202245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge causes an evaluation problem.
```
error: while querying the derivation named ‘jitsi-2.8.5426’:
while evaluating the attribute ‘installPhase’ of the derivation ‘jitsi-2.8.5426’ at <nixpkgs>/pkgs/applications/networking/instant-messengers/jitsi/default.nix:8:3:
attribute ‘architecture’ missing, at <nixpkgs>/pkgs/applications/networking/instant-messengers/jitsi/default.nix:57:45
```
