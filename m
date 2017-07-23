From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs.thefuck: support shells that don't use `/etc/profile`
Date: Sun, 23 Jul 2017 08:24:38 +0000
Message-ID: <27578.c317237339@nixpkgs.nixlore.dev>
In-Reply-To: <27578@nixpkgs.nixlore.dev>
References: <27578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27578#issuecomment-317237339
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the XCode build says `line 34: local: -n: invalid option`.
This seems to be a stdenv-related issue not related to this change (I've seen this in some others of my repos that use a `nix` image in `travis-ci` builds)
