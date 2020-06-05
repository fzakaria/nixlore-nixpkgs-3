From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read-only etc
Date: Fri, 05 Jun 2020 13:33:25 +0000
Message-ID: <3192.c639482915@nixpkgs.nixlore.dev>
In-Reply-To: <3192@nixpkgs.nixlore.dev>
References: <3192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3192#issuecomment-639482915
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>still important to me

At some point I started an implementation which was sufficient for some NixOS tests: https://github.com/7c6f434c/nixpkgs/tree/readonly-etc but it did not pay off enough in case of VM tests, and I do not use NixOS mainline boot sequence on my laptop.

(I do have /etc which is a symlink into /var/current-system/global/etc on my actual system)
