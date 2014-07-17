From: "clord" <clord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Thu, 17 Jul 2014 15:41:24 +0000
Message-ID: <2745.c49324387@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-49324387
X-GitHub-Login: clord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1. I almost made this my first nix package, but after diving in for an hour, realized it might not be a good starting point. [The manual installation instructions](https://github.com/gitlabhq/gitlabhq/blob/7-0-stable/doc/install/installation.md) look fairly complete. The problem I ran into was in propagating configuration into yaml files easily. Not sure there is a better way than sticking a shim-ruby script that does the rewriting. Then I realized what the bundler issue was that offlinehacker mentioned.
