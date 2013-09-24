From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: move XFS_FS to extra kernel config, add additional platform with USER_NS support
Date: Tue, 24 Sep 2013 16:15:22 +0000
Message-ID: <1006.c25019140@nixpkgs.nixlore.dev>
In-Reply-To: <1006@nixpkgs.nixlore.dev>
References: <1006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1006#issuecomment-25019140
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the problem was that i was not simply able to provide extra config, because XFS_QUOTA, XFS_POSIX_ACL and XFS_RT require XFS_FS enabled and i can't override that in extraConfig.

I will try to add 3.12-rc2, thanks!
