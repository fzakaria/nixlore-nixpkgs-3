From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: don't sort link flags
Date: Thu, 26 Mar 2020 09:37:45 +0000
Message-ID: <83379.c604326230@nixpkgs.nixlore.dev>
In-Reply-To: <83379@nixpkgs.nixlore.dev>
References: <83379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83379#issuecomment-604326230
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 14:57 25.03.20, symphorien wrote:
> maybe I can switch nix-du to crate2nix in nixpkgs instead of crafting an artificial example. What do you think ?

That might work now but might get lost over time. At some point we might
not have the actual test case anymore - if nix-du changes significantly.

The idea of `buildRustCrate` is to have a very quick feedback loop on
the core pieces and those that have biten us in the past. I like to add
regression tests.

I am happy to have a look at how we can add those tests. Can you post
the branch/changes you did do nix-du to trigger the error and the exact
error messages you received?
