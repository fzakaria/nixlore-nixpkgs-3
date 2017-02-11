From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adding grub option to avoid #21830 to documentation
Date: Sat, 11 Feb 2017 11:36:20 +0000
Message-ID: <22659.c279138410@nixpkgs.nixlore.dev>
In-Reply-To: <22659@nixpkgs.nixlore.dev>
References: <22659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22659#issuecomment-279138410
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not have the chance to look at NixOs specifically in that regard, but everything less than full disk encryption leaves you open to many attacks - the simplest is to install a keylogger on a non-encrpyted part of the system and snoop your password for /home. 

The [arch wiki](https://wiki.archlinux.org/index.php/disk_encryption) summs it up nicely though, but i am guessing full disk encryption will be a must for the more paranoid of us, so we may encounter this issue more often than expected.
