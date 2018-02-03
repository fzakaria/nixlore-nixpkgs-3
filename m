From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade kernel compiler to GCC 7.
Date: Sat, 03 Feb 2018 10:56:10 +0000
Message-ID: <34385.c362797847@nixpkgs.nixlore.dev>
In-Reply-To: <34385@nixpkgs.nixlore.dev>
References: <34385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34385#issuecomment-362797847
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is security problem. Can we get this merged soon? Then backport to 17.09. Then we can merge the gcc-7 branch into master, and rollback the last commit in master, leaving 17.09 with the backport.
