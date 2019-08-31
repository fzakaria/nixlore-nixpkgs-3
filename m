From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] google-compute-config.nix: fix comments, update google-*.service units, fix paths in gce
Date: Sat, 31 Aug 2019 23:11:14 +0000
Message-ID: <67848.c526872012@nixpkgs.nixlore.dev>
In-Reply-To: <67848@nixpkgs.nixlore.dev>
References: <67848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67848#issuecomment-526872012
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched shebangs and fixed paths. The scripts previously erroring into syslog are now properly executed.

We now set `virtionet` IRQ affinities, and local SSD parameters as well :-)
