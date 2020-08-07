From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox fsck breaks NixOS's fsck handling logic
Date: Fri, 07 Aug 2020 16:01:55 +0000
Message-ID: <40174.c670588894@nixpkgs.nixlore.dev>
In-Reply-To: <40174@nixpkgs.nixlore.dev>
References: <40174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40174#issuecomment-670588894
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, you are right. In the linked https://github.com/NixOS/nixpkgs/pull/41024#issuecomment-399756332 I wrote

> So I'm OK with having this in non-staging only with the next NixOS release.

The upstream patch is:

https://git.busybox.net/busybox/commit/?id=ccb8e4bc4fb74701d0d323d61e9359d8597a4272

which according to

https://github.com/mirror/busybox/commit/ccb8e4bc4fb74701d0d323d61e9359d8597a4272

is in busybox releases > 1.29.0, and it's fixed in at least NixOS 20.03.

Closing.
