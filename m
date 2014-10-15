From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SourceGraph doesn't work
Date: Wed, 15 Oct 2014 21:06:06 +0000
Message-ID: <4297.c59276243@nixpkgs.nixlore.dev>
In-Reply-To: <4297@nixpkgs.nixlore.dev>
References: <4297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4297#issuecomment-59276243
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it just wants `environment.systemPackages` to include `pkgs.graphviz`. That fixes the problem.
