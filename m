From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Thu, 14 Jun 2018 06:14:21 +0000
Message-ID: <41915.c397183026@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-397183026
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej I need it to produce a static Go binary which also uses `glibc.static` and `zlibStatic`. The main objective is to be able to copy it and run it on a non "Nix system".

I will open a new PR, based on staging, with a static output and requested changes.

Thanks for all of your comments!
