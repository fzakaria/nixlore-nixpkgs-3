From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-hybrid-graphics module: remove
Date: Sun, 15 Apr 2018 11:43:41 +0000
Message-ID: <33915.c381399992@nixpkgs.nixlore.dev>
In-Reply-To: <33915@nixpkgs.nixlore.dev>
References: <33915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33915#issuecomment-381399992
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I was just asking around on IRC for some help creating a package for  [systemd-vgaswitcheroo-units](https://github.com/0x414A/systemd-vgaswitcheroo-units) for personal use and was directed to this package/pull request from @lheckemann. 

This is something I used for a long time in Arch and I would love to have it in NixOS as well, however I mentioned in IRC that this isn't just for AMD hybrid graphics but for any kind of system with two graphics cards (AFAIK). I personally use it on a MacBook Pro with Nvidia/Intel and used it to disable the Nvidia card. I'd like to add this back and set myself as a maintainer but I think it'd be reasonable to rename the package as it's not just for AMD, would you be opposed to this @Mic92?
