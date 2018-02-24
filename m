From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.11 -> 1.13
Date: Sat, 24 Feb 2018 10:12:02 +0000
Message-ID: <35324.c368217582@nixpkgs.nixlore.dev>
In-Reply-To: <35324@nixpkgs.nixlore.dev>
References: <35324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35324#issuecomment-368217582
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify the steps I took: I moved my branch to staging, cherry picked the wayland-protocol commit and force pushed before changing the base in github.

That obviously resulted in a bunch of commits not yet merged in master to show up. Among them I assume there were commits that had new packages, python and cleanup etc.
