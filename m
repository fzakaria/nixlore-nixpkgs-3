From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add pam_wheel
Date: Wed, 30 Jul 2014 16:43:14 +0000
Message-ID: <2670.c50643757@nixpkgs.nixlore.dev>
In-Reply-To: <2670@nixpkgs.nixlore.dev>
References: <2670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2670#issuecomment-50643757
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't know @edolstra specifically but pam refuses "su". It's like screen and tmux don't behave well with pam auditing. Debian uses getuid: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=163887 .
