From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim framework does not recognize "knownPlugins" anymore?
Date: Sat, 25 Mar 2017 16:24:09 +0000
Message-ID: <24328.c289222257@nixpkgs.nixlore.dev>
In-Reply-To: <24328@nixpkgs.nixlore.dev>
References: <24328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24328#issuecomment-289222257
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that reverting

* 4b9ec73288288a693576795494705f42a626fadd
* dcab4279083a4c04c5d64d40eda3a98e903085b9

solves this problem on current unstable.

The commits were written by @edanaher - could you please investigate?
