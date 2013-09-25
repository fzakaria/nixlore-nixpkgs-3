From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: add linux 3.12-rc2
Date: Wed, 25 Sep 2013 11:22:29 +0000
Message-ID: <1010.c25078502@nixpkgs.nixlore.dev>
In-Reply-To: <1010@nixpkgs.nixlore.dev>
References: <1010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1010#issuecomment-25078502
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig: It's a little worse than "except if you're using XFS".
If the kernel was compiled with XFS support (built-in or as a module), USER_NS is disabled.
@offlinehacker made a different pull request to have a kernel_x_x_userns kernel in nixpkgs (with xfs disabled), but @edolstra mentioned he prefered this solution.
