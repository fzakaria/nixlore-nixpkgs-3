From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.memtest86 is broken
Date: Mon, 10 Feb 2014 13:51:03 +0000
Message-ID: <1722.c34632936@nixpkgs.nixlore.dev>
In-Reply-To: <1722@nixpkgs.nixlore.dev>
References: <1722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1722#issuecomment-34632936
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti The syntax changed in #1562, you need to use `boot.loader.grub.memtest86.enable = true;` now.
