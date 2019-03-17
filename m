From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] xorg: batch of updates, bump luit
Date: Sun, 17 Mar 2019 10:53:35 +0000
Message-ID: <57778.c473654397@nixpkgs.nixlore.dev>
In-Reply-To: <57778@nixpkgs.nixlore.dev>
References: <57778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57778#issuecomment-473654397
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also noteworthy AMD/ATI driver updates, which look rather exciting:
* https://lists.x.org/archives/xorg-announce/2019-March/002966.html
* https://lists.x.org/archives/xorg-announce/2019-March/002967.html

FWIW the update script dependency magic added  `mesa_noglu` and `libGL` to the ATI driver,
they were already on the AMD one? Dunno :).
