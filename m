From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 22:08:47 +0000
Message-ID: <37840.c376692126@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376692126
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like the idea of making the commands explicit instead of using package collections like utillinux that don't work across multiple platforms. I'm not entirely sure if it's a good idea to expose the fallback collections top-level since not everything is in there but it's probably fine is most cases.
