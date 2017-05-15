From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nvidia] : 404 error while installing nvidia driver
Date: Mon, 15 May 2017 07:27:42 +0000
Message-ID: <25721.c301397288@nixpkgs.nixlore.dev>
In-Reply-To: <25721@nixpkgs.nixlore.dev>
References: <25721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25721#issuecomment-301397288
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liamwigney: get the nixpkgs tree you want, e.g. via `git clone`, and then add `-I nixpkgs=path/to/your/nixpkgs/tree` to `nixos-rebuild`.  That way you can control exactly which version you build.
