From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix steamrt trying to use a missing setup.sh
Date: Thu, 18 Apr 2019 03:38:25 +0000
Message-ID: <59326.c484343990@nixpkgs.nixlore.dev>
In-Reply-To: <59326@nixpkgs.nixlore.dev>
References: <59326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59326#issuecomment-484343990
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also technically you don't need to make a tarball if you just want to use it locally.  You can do something like `nixos-rebuild -I nixpkgs=~/path/to/nixpkgs-channels` and it will build using your working copy on disk.
