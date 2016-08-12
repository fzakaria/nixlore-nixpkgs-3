From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] caddy: 0.8.3 -> 0.9
Date: Fri, 12 Aug 2016 15:50:24 +0000
Message-ID: <17680.c239483713@nixpkgs.nixlore.dev>
In-Reply-To: <17680@nixpkgs.nixlore.dev>
References: <17680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17680#issuecomment-239483713
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Thanks to `go2nix` we do have reproducible builds in `nix`. As for this pull request, I wouldn't bother with `libs.json`. It's just a matter of time before it's removed from `nixpkgs`. That `deps.json` in my repo is self sufficient. I currently run `caddy v0.9.0` using just those 2 files.
