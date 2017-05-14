From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GlusterFS python tools all have import errors
Date: Sun, 14 May 2017 23:30:50 +0000
Message-ID: <25620.c301347448@nixpkgs.nixlore.dev>
In-Reply-To: <25620@nixpkgs.nixlore.dev>
References: <25620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25620#issuecomment-301347448
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has indicated that they'd [accept a patch](https://bugzilla.redhat.com/show_bug.cgi?id=1450546#c5) that removes the hardcoded paths that I have already patched out with my NixOS patch in my PR.

So I'll try to upstream that patch for some future GlusterFS release.
