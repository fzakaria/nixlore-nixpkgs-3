From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Apply patches from 2.30 branch
Date: Thu, 24 May 2018 19:23:38 +0000
Message-ID: <41042.c391830239@nixpkgs.nixlore.dev>
In-Reply-To: <41042@nixpkgs.nixlore.dev>
References: <41042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41042#issuecomment-391830239
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about doing b) but haven't done it because there was already a patch for 2.30 with just the link to the bug, so I figured it's normal to go through all patches on each version bump and remove the unneeded ones.
It's quite easy to see that those fixes are for 2.30 looking at the links in the comments though.

I didn't do a) because of the same reason. I just used the same style which was already used in the file.
Using fetch would needlessly introduce further changes which I wanted to prevent.
Normally I would not touch such a low level package and keeping changes at a minimum is quite a good strategy in such a case. ;-)
One could argue that I shouldn't have added the other patches then but since those are used in Archlinux I found it justified.
