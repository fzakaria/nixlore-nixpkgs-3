From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Thu, 01 Mar 2018 09:29:54 +0000
Message-ID: <35622.c369532361@nixpkgs.nixlore.dev>
In-Reply-To: <35622@nixpkgs.nixlore.dev>
References: <35622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35622#issuecomment-369532361
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is blocking the channel.  What I "blindly" tried:
- it fails on 7cc74d6dc501 and works on the parent;
- current master 12422149a738 fails but works if I add revert of 7cc74d6dc501.

If noone knows an explanation soon (today), I'd revert for now, again.
