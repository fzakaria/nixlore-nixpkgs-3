From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv should have defaults for gemfile, lockfile and gemset
Date: Wed, 07 Sep 2016 04:05:36 +0000
Message-ID: <18384.c245169179@nixpkgs.nixlore.dev>
In-Reply-To: <18384@nixpkgs.nixlore.dev>
References: <18384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18384#issuecomment-245169179
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you have in mind? Setting `gemfile = ./Gemfile` in `bundler-env/default.nix` won't work.
