From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: neovim-ruby 0.3.1 -> 0.4.0
Date: Sat, 15 Jul 2017 17:03:36 +0000
Message-ID: <25772.c315547686@nixpkgs.nixlore.dev>
In-Reply-To: <25772@nixpkgs.nixlore.dev>
References: <25772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25772#issuecomment-315547686
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbaum98 thanks! I updated it to the current version and also updated the `Gemfile.lock`. You can update ruby packages with:

```
$ bundler lock # updates Gemfile.lock
$ bundix # updates gemset.nix from Gemfile.lock (in nixpkgs as package "bundix")
```
