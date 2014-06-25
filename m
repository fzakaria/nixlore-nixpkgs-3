From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: setup-hook.sh bug fix.
Date: Wed, 25 Jun 2014 05:48:54 +0000
Message-ID: <3053.c47062812@nixpkgs.nixlore.dev>
In-Reply-To: <3053@nixpkgs.nixlore.dev>
References: <3053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3053#issuecomment-47062812
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> POSIX®/SUSv3 does not specify the behaviour of test in cases where there are more than 4 arguments. If you write a script that might not be executed by Bash, the behaviour might be different!

Yes, your PR seems to improve portability of the setup hook. So you do run it with something that isn't real Bash, or where do you suggest the problem is?
