From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Lua for sile
Date: Sat, 25 Jan 2020 19:51:19 +0000
Message-ID: <78432.c578437487@nixpkgs.nixlore.dev>
In-Reply-To: <78432@nixpkgs.nixlore.dev>
References: <78432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78432#issuecomment-578437487
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar You don't have to submit all generated-packages.nix modifications. With `git add -p`, one can select updates only for his/her package. Anyway right now because pulseaudio is mentioned in the csv file, it generates some code so let's keep as much as possible generated.

If you don't beat me to it, I will prepare sthg next week.
