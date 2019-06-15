From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: Fix CA files
Date: Sat, 15 Jun 2019 08:02:57 +0000
Message-ID: <63029.c502345069@nixpkgs.nixlore.dev>
In-Reply-To: <63029@nixpkgs.nixlore.dev>
References: <63029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63029#issuecomment-502345069
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I have to admit that I never really used the client mode of `stunnel` in production with this module. If you're using it, maybe we should consider adding a meta maintainers field with us both as [outlined here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/meta.nix). I think this just means adding a `meta.maintainers` attribute.
