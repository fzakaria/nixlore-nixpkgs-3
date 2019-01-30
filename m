From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GHCJS: Fix 8.4 and add 8.6
Date: Wed, 30 Jan 2019 09:27:41 +0000
Message-ID: <53978.c458873170@nixpkgs.nixlore.dev>
In-Reply-To: <53978@nixpkgs.nixlore.dev>
References: <53978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53978#issuecomment-458873170
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for 8.2, I thought it was working but I guess not. While trying to fix it just now, I'm finding it needs several annoying overrides, including downgrading `wl-pprint-text`. Considering both the trouble and the fact that it seems the GHCJS community largely skipped 8.2 completely, I think we should probably just remove 8.2. Sound good, @peti?

Building 8.4 and 8.6 now. Looks like they'll finish. Once they do I'll push the fixes and this should be good to merge.
