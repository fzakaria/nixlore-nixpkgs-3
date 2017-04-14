From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilers should be supported better/more available
Date: Fri, 14 Apr 2017 20:20:56 +0000
Message-ID: <24899.c294229181@nixpkgs.nixlore.dev>
In-Reply-To: <24899@nixpkgs.nixlore.dev>
References: <24899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24899#issuecomment-294229181
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's too bad, really.  Some targets work a bit, even if it's not that well documented.  In my experience it's often about finding patches to individual packages to make them cross-compile, and I think there's still very few nixpkgs users/contributors of cross-compiling stuff.  We do CI of a few examples: http://hydra.nixos.org/jobset/nixpkgs/cross-trunk#tabs-jobs
