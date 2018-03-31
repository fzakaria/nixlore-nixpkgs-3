From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: explicitly search libGL path as fallback
Date: Sat, 31 Mar 2018 10:24:37 +0000
Message-ID: <38168.r108489689@nixpkgs.nixlore.dev>
In-Reply-To: <38168@nixpkgs.nixlore.dev>
References: <38168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38168#pullrequestreview-108489689
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch looks good, should even work on darwin. Scary stuff though, and glibc provides [zero official documentation](https://sourceware.org/git/?p=glibc.git;a=blob;f=manual/libdl.texi;hb=HEAD) on `dlopen()` ...
