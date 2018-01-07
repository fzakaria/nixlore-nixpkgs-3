From: "shankerwangmiao" <shankerwangmiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build a mirror of cache.nixos.org or anything else to speed up nixos-install?
Date: Sun, 07 Jan 2018 08:26:44 +0000
Message-ID: <32659.c355807462@nixpkgs.nixlore.dev>
In-Reply-To: <32659@nixpkgs.nixlore.dev>
References: <32659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32659#issuecomment-355807462
X-GitHub-Login: shankerwangmiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I'm quite confused with the command `nix` mentioned in your post about setting up a mirror. After a successful installation of nix using `curl https://nixos.org/nix/install | sh`, I ended up with several commands beginning with `nix-` such as `nix-build`, `nix-daemon` and there was no such executable in the name `nix`. I cannot find the command in your docker [image] (https://hub.docker.com/r/nixos/nix/), either. Furthermore, there seems no introduction for the `nix` command in your [manual] (https://nixos.org/nix/manual/).

I wonder if `nix` is an internal tool or I am missing something. Where can I find the `nix` command？
