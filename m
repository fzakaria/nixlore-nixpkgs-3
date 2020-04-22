From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Wed, 22 Apr 2020 22:43:34 +0000
Message-ID: <85790.c618077838@nixpkgs.nixlore.dev>
In-Reply-To: <85790@nixpkgs.nixlore.dev>
References: <85790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790#issuecomment-618077838
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coreboot's v002 spews an endless slew of errors, on both my thinkpad t410 and a friend's desktop
i'm fairly confident these are not real errors,
they go away when switching to the latest version from memtest.org or coreboot.org
and these devices otherwise worked fine, so it seems unlikely there's that many faults
@ajs124's VM test works for me though
