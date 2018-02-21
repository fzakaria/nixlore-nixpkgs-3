From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-common: Add CFS_BANDWIDTH
Date: Wed, 21 Feb 2018 22:05:30 +0000
Message-ID: <35043.c367490854@nixpkgs.nixlore.dev>
In-Reply-To: <35043@nixpkgs.nixlore.dev>
References: <35043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35043#issuecomment-367490854
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus the option should be fine. Overhead is nearly unmeasurable even in synthetic benchmarks. 
I also checked  that both Ubuntu and Archlinux have that flag enabled.
