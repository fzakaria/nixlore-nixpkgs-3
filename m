From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] memtest86-efi: backport to 19.03
Date: Sun, 28 Jul 2019 01:04:10 +0000
Message-ID: <61806.c515724429@nixpkgs.nixlore.dev>
In-Reply-To: <61806@nixpkgs.nixlore.dev>
References: <61806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61806#issuecomment-515724429
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr Thanks for reviewing this.

> Any reason for 20e0daa not cherry-picking -x ecb90ae?

No good reason.  I probably just forgot to `cherry-pick -x` it.

I just went back and re-did the commits so that ecb90ae has been cherry-picked.  Hopefully it should be good to merge now.
