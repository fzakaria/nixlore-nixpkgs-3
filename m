From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: HID_BATTERY_STRENGTH=yes
Date: Sat, 07 Sep 2019 21:48:20 +0000
Message-ID: <68149.c529149497@nixpkgs.nixlore.dev>
In-Reply-To: <68149@nixpkgs.nixlore.dev>
References: <68149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68149#issuecomment-529149497
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I merged it, leaving the target branch to staging, but this was a bit on the cusp of what should be going into staging, and what shouldn't. In my opinion this would have been fine on master. Why is this important now? Because of the 19.09 fork.

What I propose is to backport the change in 19.09 as soon as convenient, @lheckemann, @disassembler do you see any reason not to?
