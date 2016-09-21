From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 10:56:26 +0000
Message-ID: <18792.c248577850@nixpkgs.nixlore.dev>
In-Reply-To: <18792@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#issuecomment-248577850
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This second approach patches rubygems to install gems with --user-install by default. Bundler still tries to install gems in the Gem.default_dir which is inside the derivation.
