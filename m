From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove meta.available checks
Date: Wed, 12 Sep 2018 13:54:56 +0000
Message-ID: <45727.c420657043@nixpkgs.nixlore.dev>
In-Reply-To: <45727@nixpkgs.nixlore.dev>
References: <45727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45727#issuecomment-420657043
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of f6b29c69beb2cd60aebf19c0d088e53ae939dc4f

pkgs/tools/filesystems/ceph/generic.nix
pkgs/development/libraries/wiredtiger/default.nix

still use `==` instead of `platformMatch`.
