From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vswitches : Fix vswitch-netdev.service going down just after startup
Date: Fri, 09 Feb 2018 07:44:34 +0000
Message-ID: <34586.c364359439@nixpkgs.nixlore.dev>
In-Reply-To: <34586@nixpkgs.nixlore.dev>
References: <34586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34586#issuecomment-364359439
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more testing, it seems this patch might not be enough to definitely fix the issue.

I have done some more testing by adding a good old `sleep 10` command which seems to do the trick more reliably. But I am not a fan of this solution (unless you guys say it's ok...).
