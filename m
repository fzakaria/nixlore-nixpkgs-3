From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New `nixos` executable
Date: Thu, 15 Oct 2020 13:03:23 +0000
Message-ID: <54188.c709310190@nixpkgs.nixlore.dev>
In-Reply-To: <54188@nixpkgs.nixlore.dev>
References: <54188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54188#issuecomment-709310190
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not just about usability by the way, there is a lot of duplication in the `nixos-*` tooling. They all accept roughly the same nix options,  which get passed through to nix calls. And actually they do get out of sync with both nix itself and each other from time to time..
