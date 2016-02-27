From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox installs all applets as symlinks by default
Date: Sat, 27 Feb 2016 06:58:04 +0000
Message-ID: <10716.c189590023@nixpkgs.nixlore.dev>
In-Reply-To: <10716@nixpkgs.nixlore.dev>
References: <10716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10716#issuecomment-189590023
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) is any work planned for this?

I see 3 approaches:
1. Make a busyboxWithLinks attribute and let busybox only install the binary
2. Set the busybox priority to low, which was already proposed
3. Make a busyboxBinaryOnly attribute

I think 2 and 3 have the least chance of being breaking changes and they can both be implemented at the same time.

@cleverca22is this something you can take on, make a PR?

On phone, sorry for brevity…
