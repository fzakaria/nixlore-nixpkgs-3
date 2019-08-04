From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] OCaml build support: add oasis build system
Date: Sun, 04 Aug 2019 16:21:33 +0000
Message-ID: <65715.c518016782@nixpkgs.nixlore.dev>
In-Reply-To: <65715@nixpkgs.nixlore.dev>
References: <65715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65715#issuecomment-518016782
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl as you can see in [the commit](https://github.com/NixOS/nixpkgs/pull/65715/commits/d940b4413794f85435ccb02be40d288faefedf36) this build helper effectively simplifies writing derivations for packages using oasis to specifying the source and dependencies without having to touch the build itself if the package doesn't do anything non standard.
