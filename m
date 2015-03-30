From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update python package enum34 1.0 -> 1.0.4
Date: Mon, 30 Mar 2015 16:19:56 +0000
Message-ID: <7028.c87740609@nixpkgs.nixlore.dev>
In-Reply-To: <7028@nixpkgs.nixlore.dev>
References: <7028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7028#issuecomment-87740609
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm perhaps I should update the dependency of `enum34` in [beets](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/audio/beets/default.nix#L73) to be optional dependent on python version being less 3.4?
