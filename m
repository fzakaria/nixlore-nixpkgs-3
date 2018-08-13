From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Mon, 13 Aug 2018 19:00:21 +0000
Message-ID: <44186.c412627455@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-412627455
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Testing on x86_64-linux:
error: while querying the derivation named 'conkeror-1.0.4':
while evaluating the attribute 'buildCommand' of the derivation 'conkeror-1.0.4' at /home/admin/nix/nixpkgs-x/pkgs/stdenv/generic/make-derivation.nix:179:11:
attribute 'execdir' missing, at /home/admin/nix/nixpkgs-x/pkgs/applications/networking/browsers/firefox/wrapper.nix:109:32
```
