From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [RDY] fcitx: fix keyboard not found
Date: Wed, 27 Dec 2017 03:33:44 +0000
Message-ID: <29558.c354045871@nixpkgs.nixlore.dev>
In-Reply-To: <29558@nixpkgs.nixlore.dev>
References: <29558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29558#issuecomment-354045871
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it. I also saw the dependency, I will give it
another shot this evening. Do you think using libsForQt5 as in
https://github.com/NixOS/nixpkgs/pull/32622/files#diff-036410e9211b4336186fc613f7200b12R17049
could solve the cmake failure ?

It is true that it is not esy to package, neither it is easy to develop/track
so many sub-repositories. Yet the fcitx developer has been really
helpful so far. Thanks for your work on this. I am not accustomed to IMEs
yet, I used to complain about software not supporting European accents but
I guess Asia/Arabic countries have it even harder.
