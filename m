From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: Should statically link against jemalloc on OSX
Date: Fri, 07 Jul 2017 23:09:04 +0000
Message-ID: <27223.c313813258@nixpkgs.nixlore.dev>
In-Reply-To: <27223@nixpkgs.nixlore.dev>
References: <27223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27223#issuecomment-313813258
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jamessan 
We're still using jemalloc v4.5.0. Are you sure that it is actually affected?

Perhaps we need input from Nix users that are vim users just to verify that it is the case.

/cc @garbas @lnl7
