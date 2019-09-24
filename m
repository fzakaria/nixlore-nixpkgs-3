From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfree not working for for unstable in users.users.user-name.packages
Date: Tue, 24 Sep 2019 14:04:59 +0000
Message-ID: <69347.c534574187@nixpkgs.nixlore.dev>
In-Reply-To: <69347@nixpkgs.nixlore.dev>
References: <69347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69347#issuecomment-534574187
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think this is a bug. `nixpkgs.config` refers to the config for only the `nixos` channel I believe.
