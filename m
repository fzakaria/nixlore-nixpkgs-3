From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Sun, 04 Jan 2015 18:08:24 +0000
Message-ID: <5246.c68642327@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-68642327
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most interesting effect of having SAL for me would be running Nix-managed services on Ubuntu. Right now I'm looking at nix-rehash, but this looks much more promising.

There are environments where I can't change the base OS (because of existing procedures, other users, or just no support from cloud provider), but I'd still like to use Nix for parts of it. Right now I can only use it for packages, but not really for services configuration.
