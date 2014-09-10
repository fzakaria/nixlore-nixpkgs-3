From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer 0.7.0
Date: Wed, 10 Sep 2014 17:48:28 +0000
Message-ID: <4021.c55153957@nixpkgs.nixlore.dev>
In-Reply-To: <4021@nixpkgs.nixlore.dev>
References: <4021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4021#issuecomment-55153957
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I upgraded all the go dependencies (because the go compiler does this if you just build packer outside of nix).

I removed dependencies no longer needed & added new ones.

I tested that it compiles & installs properly.
