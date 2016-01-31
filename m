From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Sun, 31 Jan 2016 13:42:57 +0000
Message-ID: <12719.c177504893@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-177504893
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that, despite setting `boot.extraModulePackages = [ pkgs.linuxPackages.nvidia_x11_beta ];`, the stable driver is the one that's loaded. It compiles the beta version, it just doesn't use it.

Any tips?
