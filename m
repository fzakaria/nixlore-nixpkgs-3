From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TeXLive: update to 2012 snapshot from Debian
Date: Wed, 18 Jul 2012 13:58:57 +0000
Message-ID: <45.c7069547@nixpkgs.nixlore.dev>
In-Reply-To: <45@nixpkgs.nixlore.dev>
References: <45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45#issuecomment-7069547
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, but I was wrong. The package fails to compile because `buildDefsPackage` has been broken. I saw the error on a machine that used chroot builds, and assumed that chroot builds were to blame, but in fact the original Tex expression fails to compile, too, so clearly this update didn't cause any trouble. Another commit did.

Thanks for investigating, will try to fix
