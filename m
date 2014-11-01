From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] WIP Make boost 156 the default
Date: Sat, 01 Nov 2014 11:57:12 +0000
Message-ID: <4238.c61365940@nixpkgs.nixlore.dev>
In-Reply-To: <4238@nixpkgs.nixlore.dev>
References: <4238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4238#issuecomment-61365940
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Botan is broken: it cannot find `boost/filesystem.hpp` at http://hydra.nixos.org/build/16623375/nixlog/1/raw.
The Nixpkgs tarball is also broken, but the issue is unrelated. I think that one can be fixed by merging the current version of `master` into the topic branch.
