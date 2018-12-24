From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of bootstrap-tools for compatible architectures
Date: Mon, 24 Dec 2018 14:31:17 +0000
Message-ID: <51185.c449740716@nixpkgs.nixlore.dev>
In-Reply-To: <51185@nixpkgs.nixlore.dev>
References: <51185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51185#issuecomment-449740716
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need bootstrap-tools (with all its packing and unpacking code on busybox shell) since it is possible to dump the required tools into .nar ...

Probably not! I think this is a legacy thing where you couldn't always unpack with plain old Nix expressions before 2.0. There may be some small optimizations done in bootstrap-tools to make things a little bit smaller though.
