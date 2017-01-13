From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve documentation on how to generate NixOS ISO
Date: Fri, 13 Jan 2017 11:53:11 +0000
Message-ID: <21840.c272426478@nixpkgs.nixlore.dev>
In-Reply-To: <21840@nixpkgs.nixlore.dev>
References: <21840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21840#issuecomment-272426478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By specifying `-I nixos-config=` you set location of your `configuration.nix`.  You want to use your own and import that ISO config into it (via `imports = [ ...]`).
