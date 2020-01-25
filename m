From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardkernel_4_14: 4.14.120-160 -> 4.14.165-172
Date: Sat, 25 Jan 2020 22:43:28 +0000
Message-ID: <77475.c578449925@nixpkgs.nixlore.dev>
In-Reply-To: <77475@nixpkgs.nixlore.dev>
References: <77475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77475#issuecomment-578449925
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr This kernel boots correctly from a cold boot, but it hangs early in the boot process after a reboot. This happens with the old version as well, so I don't think it should block this PR.

I suspect it might be the problem described here: https://forum.odroid.com/viewtopic.php?t=35692
