From: "chexxor" <chexxor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker support
Date: Wed, 27 Nov 2013 05:59:47 +0000
Message-ID: <1088.c29362106@nixpkgs.nixlore.dev>
In-Reply-To: <1088@nixpkgs.nixlore.dev>
References: <1088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1088#issuecomment-29362106
X-GitHub-Login: chexxor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, this issue is ambiguous.

The creator of this issue created one answer, which uses only Nix package management. Instead of using Puppet or some other configuration management tool to provision the contents of a Docker container, he uses Nix to provision its contents.

Here's a blog post which introduces his product.
http://zef.me/6049/nix-docker
