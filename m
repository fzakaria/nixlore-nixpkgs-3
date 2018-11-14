From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Wed, 14 Nov 2018 18:31:12 +0000
Message-ID: <50003.c438768633@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#issuecomment-438768633
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only tangential to this PR but I'm thinking that we may want to restructure our node packaging a bit.

What I want is one JSON file for _all_ nodejs versions (`node-packages.json`), whichever that version may be at the time).
This is meant for popular tooling like alternative package managers and the like.

We would also have a set of version specific files (`node-packages-v6.json`).
These could be seen as a "staging area" for `node-packages.json`.
