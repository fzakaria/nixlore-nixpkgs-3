From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Firefox fix
Date: Wed, 15 Mar 2017 16:07:56 +0000
Message-ID: <23917.c286791661@nixpkgs.nixlore.dev>
In-Reply-To: <23917@nixpkgs.nixlore.dev>
References: <23917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23917#issuecomment-286791661
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's make Hydra start getting binaries, so that we can bump of that "ancient" nixos-unstable.

Your hash might've differed because the `debugBuild` change adds `patches = [];`.
