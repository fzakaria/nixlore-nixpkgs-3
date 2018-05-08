From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible squashfs
Date: Tue, 08 May 2018 07:16:03 +0000
Message-ID: <40144.c387308145@nixpkgs.nixlore.dev>
In-Reply-To: <40144@nixpkgs.nixlore.dev>
References: <40144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40144#issuecomment-387308145
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two of the patches [were proposed on a mailing list](https://sourceforge.net/p/squashfs/mailman/message/34673610/) but received no reply as far as I can see. The squashfs-tools author [said](https://patchwork.kernel.org/patch/9544197/) in a different thread:

> The repo at kernel.org is the official repo.  It hasn't been updated in a while
> simply because the tools are considered stable, and I have not had a burning
> desire to add new features for a while.

I cannot find any attempt to upstream the third patch.

I’ll try to contact the squashfs-tools author and ask if these patches can be included. In the mean time I’ll try to make a pull request to apply them separately in nixpkgs.
