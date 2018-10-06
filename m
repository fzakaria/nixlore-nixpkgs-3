From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: use default patchelf, "fixes" nacl_helper crashing.
Date: Sat, 06 Oct 2018 04:27:41 +0000
Message-ID: <47612.c427544993@nixpkgs.nixlore.dev>
In-Reply-To: <47612@nixpkgs.nixlore.dev>
References: <47612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47612#issuecomment-427544993
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I'm not sure I can look into this just now-- and assuming this impacts others I'm inclined to see this merged (effectively reverting the change I introduced causing the regression by moving to patchelfUnstable for this).  I've applied it locally in the meantime, so it seems almost dishonest to leave it broken upstream O:).

But it would be good to isolate the issue and report upstream, just not sure when that'll happen :).
