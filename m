From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create compilation database for C/C++ packages
Date: Wed, 16 Jan 2019 09:07:25 +0000
Message-ID: <53832.c454704472@nixpkgs.nixlore.dev>
In-Reply-To: <53832@nixpkgs.nixlore.dev>
References: <53832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53832#issuecomment-454704472
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably need to explain the intended use case with nix* better.  When you set up a nix-shell build environment (which you apparently want anyway), generating a compilation database seems trivial to me.  Even if there's no build system support, I use `bear make` and that's all, for example.
