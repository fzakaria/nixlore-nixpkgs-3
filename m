From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: update to 0.10 release
Date: Wed, 30 Apr 2014 12:12:56 +0000
Message-ID: <2398.c41789146@nixpkgs.nixlore.dev>
In-Reply-To: <2398@nixpkgs.nixlore.dev>
References: <2398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2398#issuecomment-41789146
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for updating this!

I can't build it on my nixos x86_64: it tries to download the snapshot rust-stage0-2014-03-28-b8601a3-linux-x86_64-a7b2af1076d48e4a687a71a21478293e834349bd.tar.bz2, which is not the one specified in the expression.

Do you build it in a chroot to make sure it doesn't download the snapshot during the build?
