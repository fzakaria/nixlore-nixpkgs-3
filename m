From: "acertain" <acertain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccacheStdenv does not pass libc tests
Date: Wed, 27 May 2015 07:53:39 +0000
Message-ID: <2387.c105807791@nixpkgs.nixlore.dev>
In-Reply-To: <2387@nixpkgs.nixlore.dev>
References: <2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2387#issuecomment-105807791
X-GitHub-Login: acertain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ccache is erroring with `ccache: error: Failed to create directory /nix/var/ccache/tmp: Permission denied` (chroot disabled) using @wmertens's config for me
