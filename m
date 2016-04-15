From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: only try to remove non-overlayfs dirs
Date: Fri, 15 Apr 2016 12:03:49 +0000
Message-ID: <14720.c210438704@nixpkgs.nixlore.dev>
In-Reply-To: <14720@nixpkgs.nixlore.dev>
References: <14720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14720#issuecomment-210438704
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to fix my commit first somehow. It shouldn't include `/nix/store` unconditionally.
I still don't understand why it's an Invalid argument to remove `/mnt/nix` there though.
