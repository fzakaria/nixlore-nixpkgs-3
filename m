From: "osmano807" <osmano807@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Thu, 10 Oct 2013 21:20:53 +0000
Message-ID: <386.c26092816@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-26092816
X-GitHub-Login: osmano807
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use Arch Linux x86_64, and gdbm 1.10 is installed from the repository.

I'm not using chroot, in fact, I'm using the single-user mode.

Build log: https://gist.github.com/osmano807/6925673
Something strange on line [263](https://gist.github.com/osmano807/6925673#file--L263), I think `/usr/lib` and others should not be there

env-vars: https://gist.github.com/osmano807/6925727
