From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kdevelop5 beta 2
Date: Tue, 10 May 2016 16:59:27 +0000
Message-ID: <14638.c218222366@nixpkgs.nixlore.dev>
In-Reply-To: <14638@nixpkgs.nixlore.dev>
References: <14638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14638#issuecomment-218222366
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without okteta it seems to build fine, opened, compiled and ran in debug a small C99 Makefile project.
It seems that the issue with qtscript, at-lest for this commit, affects okteta only. qtscript is used by other packages in the commit, kdevplatform for example.  
Not sure how to fix the problem with okteta and qtscript.
