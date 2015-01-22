From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add per-package whitelisting for non-free packages
Date: Thu, 22 Jan 2015 17:39:16 +0000
Message-ID: <5899.c71062569@nixpkgs.nixlore.dev>
In-Reply-To: <5899@nixpkgs.nixlore.dev>
References: <5899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5899#issuecomment-71062569
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually supported, but undocumented. There is an option to white-list packages even if they are unfree, called `allowUnfreePredicate` in the code.

Look [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L26)
