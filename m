From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fedora 20 support
Date: Sun, 27 Oct 2013 15:53:42 +0000
Message-ID: <1121.c27171730@nixpkgs.nixlore.dev>
In-Reply-To: <1121@nixpkgs.nixlore.dev>
References: <1121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1121#issuecomment-27171730
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can add support for generating Fedora 20 RPMs once it's released. (I just added Fedora 19 support a few days ago...)

In the meantime, maybe you can use the Nix binary tarball on that machine? It contains its own copy of Perl so it should work on any distro.
