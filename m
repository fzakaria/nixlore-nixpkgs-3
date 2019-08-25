From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] MythTV 29.1 -> 30.0
Date: Sun, 25 Aug 2019 20:42:11 +0000
Message-ID: <67191.c524662130@nixpkgs.nixlore.dev>
In-Reply-To: <67191@nixpkgs.nixlore.dev>
References: <67191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67191#issuecomment-524662130
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Important before merging:**

I need to somehow to detect if mythtv is being build on a system using some "nvidia*" driver and if not mythtv should be build with "--disable-xnvctrl" as an additional configureFlags.
This could be done with some .override option. Just need to figure out how to do this. 

Also line 6673 should be commented to avoid build errors. I'll patch that after the above has been solved.
