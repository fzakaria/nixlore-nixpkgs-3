From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Add option for building and/or deploying on a remote host
Date: Tue, 15 Dec 2015 23:56:43 +0000
Message-ID: <11279.c164939404@nixpkgs.nixlore.dev>
In-Reply-To: <11279@nixpkgs.nixlore.dev>
References: <11279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11279#issuecomment-164939404
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp I've fixed the Nix building parts now, I hope. Things got a bit messier since we need to build nix _both_ locally and remotely.

I've also made ssh use a master connection (and `NIX_SSHOPTS`)
