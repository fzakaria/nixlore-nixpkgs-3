From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashplayer: 27.0.0.170 -> 27.0.0.183
Date: Thu, 26 Oct 2017 05:49:53 +0000
Message-ID: <30793.c339558678@nixpkgs.nixlore.dev>
In-Reply-To: <30793@nixpkgs.nixlore.dev>
References: <30793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30793#issuecomment-339558678
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it was not a vulnerability with a known exploit. But anyway it is worse than a deadlock.

The most likely reason of the crash is a memory corruption, and it is not too unlikely that the same memory corruption can be made exploitable with enough effort. In similar situations with a crash in Gecko Mozilla usually publically says «probably it is an arbitrary remote code execution» but never investigates exploitability on its own.

I think it is actually nice of Adobe to provide the bug description that allows those who waited for the bugfix to notice. But I would expect the description to be an identification of the relevant bug reports, not of the full impact.
