From: "Fedcomp" <Fedcomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which package provides file "foo"
Date: Fri, 12 Feb 2021 15:53:20 +0000
Message-ID: <1751.c778277008@nixpkgs.nixlore.dev>
In-Reply-To: <1751@nixpkgs.nixlore.dev>
References: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751#issuecomment-778277008
X-GitHub-Login: Fedcomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@attila-lendvai just solved it, use `gitFull` instead of `git` in `/etc/nixos/configuration.nix` `environment.systemPackages = with pkgs; [ ... ]`
