From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GHCJS: Build on Hydra
Date: Thu, 26 Sep 2019 19:53:51 +0000
Message-ID: <69441.c535661245@nixpkgs.nixlore.dev>
In-Reply-To: <69441@nixpkgs.nixlore.dev>
References: <69441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69441#issuecomment-535661245
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. I'm just reverting https://github.com/NixOS/nixpkgs/commit/c3f38ddd8bfee421de8d0706818b0d719b249839#diff-4116108f0fbaf16722c9fcecbda635c5 which disabled Hydra builds while GHCJS was broken.
