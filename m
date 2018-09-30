From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 6-2017-q2-update -> 7-2018-q2-update
Date: Sun, 30 Sep 2018 08:26:13 +0000
Message-ID: <47542.c425704043@nixpkgs.nixlore.dev>
In-Reply-To: <47542@nixpkgs.nixlore.dev>
References: <47542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47542#issuecomment-425704043
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek addressed in eaa8bb5be5e7b41ff1fe4aa6bc104c010ccfe1f8 by keeping the default to gcc-arm-embedded-6. Cleaner option would be set 7 as default and fix the packages built using gcc-arm-embedded, there are not too many (gnuk, blackmagic, betaflight, inav, opentx, axoloti), but I don't want to touch other's people packages now as I am quite new to this. Third option is to set dependencies of mentioned packages to "gcc-arm-embedded-6" instead of "gcc-arm-embedded". What do you think?
