From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-line-tools: Update broken URL and packages
Date: Sat, 18 Apr 2015 18:09:24 +0000
Message-ID: <7287.c94188243@nixpkgs.nixlore.dev>
In-Reply-To: <7287@nixpkgs.nixlore.dev>
References: <7287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7287#issuecomment-94188243
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this could go into master.  

Currently, trying to install anything on Darwin after installing Nix from scratch using the instructions from [the wiki](https://nixos.org/wiki/Nix_on_OS_X) will immediately result in a failure because of the broken URL.
