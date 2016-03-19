From: "aespinosa" <aespinosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: use Gem.use_paths to load gems
Date: Sat, 19 Mar 2016 20:23:13 +0000
Message-ID: <13975.c198779419@nixpkgs.nixlore.dev>
In-Reply-To: <13975@nixpkgs.nixlore.dev>
References: <13975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13975#issuecomment-198779419
X-GitHub-Login: aespinosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my pleasure. I'll take a look at bundlerEnv when I have time.

These days I just manually craft a bunch of `buildRubyGem`s as my bundler replacement like in https://github.com/aespinosa/dot-nix/commit/20fe54dc8fd9ca8e6d1558b6a231072fb6c1bf92 . So I tend to exercise this part of the ruby infrastructure more.
