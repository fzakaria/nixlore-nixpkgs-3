From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openclonk
Date: Wed, 07 Sep 2016 01:19:41 +0000
Message-ID: <17931.c245146717@nixpkgs.nixlore.dev>
In-Reply-To: <17931@nixpkgs.nixlore.dev>
References: <17931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17931#issuecomment-245146717
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The soundtrack license text doesn't say anything about modified versions, so `free` may be misleading consumers who associate "free" with libre software princples. To be safe, we should use at least `unfreeRedistributable` for the soundtrack. The wording "the game may use and distribute the soundtrack" suggests to me that the soundtrack cannot be distributed independently of the game, but that may just be unfortunate phrasing or poor reading comprehension on my part.

If users were able to download the soundtrack at their own discretion, we'd be able to sidestep the whole issue.
