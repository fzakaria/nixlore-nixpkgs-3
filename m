From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gd: cherry-pick a temporary patch for darwin
Date: Tue, 19 Jul 2016 14:40:34 +0000
Message-ID: <17083.c233654113@nixpkgs.nixlore.dev>
In-Reply-To: <17083@nixpkgs.nixlore.dev>
References: <17083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17083#issuecomment-233654113
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shoot, I'm sure I did use `nix-prefetch-url` as that's what I always do to get a hash. I'm a bit confused about the hash issue, actually. Why would having used `nix-prefetch-url` make it okay for the hash of a `fetchpatch` output to be wrong? And how should I have obtained the `fetchpatch` hash?
