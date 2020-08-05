From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When /boot is full, system rebuilds fail
Date: Wed, 05 Aug 2020 11:47:22 +0000
Message-ID: <23926.c669147172@nixpkgs.nixlore.dev>
In-Reply-To: <23926@nixpkgs.nixlore.dev>
References: <23926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23926#issuecomment-669147172
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can check `ls -l /nix/var/nix/profiles/system-*/kernel` for the hashes of files only in generations that have NOT been deleted.

Fixed that for you.

FWIW, I usually just go by kernel version numbers rather than trying to match up hashes. Every time I filled up /boot I had enough ancient kernels and initrds lying around that it was easy to find some I knew I wouldn't need any more.
