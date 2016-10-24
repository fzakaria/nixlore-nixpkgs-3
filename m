From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: Fix regression from 29caa185a7e4aaa0d621a4f117f3e8f653261fda
Date: Mon, 24 Oct 2016 20:10:52 +0000
Message-ID: <19054.c255851621@nixpkgs.nixlore.dev>
In-Reply-To: <19054@nixpkgs.nixlore.dev>
References: <19054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19054#issuecomment-255851621
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar: yes, it was reverted in both.

25be65f which I've put in master, but not release-16.09, fixes 99.9% of the issue for me. I suspect if nobody complains in the next couple of weeks, it should be safe to cherry-pick to stable, but up to you…

Looking forward to meet you tomorrow!
