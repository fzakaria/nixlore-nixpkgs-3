From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: we don't need to build vendored packages
Date: Sat, 09 Apr 2016 12:35:26 +0000
Message-ID: <14493.c207784624@nixpkgs.nixlore.dev>
In-Reply-To: <14493@nixpkgs.nixlore.dev>
References: <14493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14493#issuecomment-207784624
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a little more background :)
I want to make possible to generate `goPackages` automatically and make it easier to introduce new one. I'm trying to do this with https://github.com/kamilchm/go2nix prototype.
I can generate full derivation with it for any go package. I started to check if I can generate all `goPackages` from `all-packages.nix` one by one. I found one problem trying to do it for Consul generated as https://gist.github.com/kamilchm/2d239a8c2f14af99e5d412fedb62ecd4
But it builds successful after this PR.
