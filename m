From: "mbsulliv" <mbsulliv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider bundling the .config file used to build the kernel as part of the linux-$(uname -r) package
Date: Thu, 19 Feb 2015 17:57:38 +0000
Message-ID: <6444.c75102119@nixpkgs.nixlore.dev>
In-Reply-To: <6444@nixpkgs.nixlore.dev>
References: <6444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6444#issuecomment-75102119
X-GitHub-Login: mbsulliv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the awesome workaround!  It worked exactly as you described and I was able to build the kernel module with the correct modversion information.

I still think there is value in adding the information to the package so that you don't have to be on a running system.
