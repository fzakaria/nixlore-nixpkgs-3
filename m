From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.linux.override { extraConfig = ... } stopped working?
Date: Fri, 26 Aug 2016 16:43:05 +0000
Message-ID: <17989.c242787045@nixpkgs.nixlore.dev>
In-Reply-To: <17989@nixpkgs.nixlore.dev>
References: <17989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17989#issuecomment-242787045
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using the top-level `linux` directly or via `linuxPackages`? In the latter case, my experience has been that only overriding the top-level `linux` is insufficient, you need to construct a new `linuxPackages` as well.
