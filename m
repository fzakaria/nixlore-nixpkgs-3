From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord-phoenix{,-canary,-development,-ptb,-stable}: init
Date: Wed, 16 Dec 2026 13:21:28 +0000
Message-ID: <600743.c7772139022@nixpkgs.nixlore.dev>
In-Reply-To: <600743@nixpkgs.nixlore.dev>
References: <600743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600743#issuecomment-7772139022
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216132128.vWdfGtTxkifrRAqYmq-azcRTfNWgsw07f0B0aSv6sFA@z>

@Artturin @Infinidoge @jopejoe1 @Scrumplex @sophiebsw

Sorry for tagging you all again (since I had to close the last PR), but would any of you be willing to maintain Discord Phoenix as well?

Also, do you have any ideas on what we should do with the main Discord package? I imagine it will stick around for a good while, but I think it's best to start planning ahead. Once Phoenix is officially out (as in stable and main offering by Discord), maybe we could merge it into `pkgs.discord{,-*}` and move the Electron version behind an alias, or handle it another way?

While I'm at it, this seems like a good time to ask ahead of time: would any of you be interested in maintaining [Sunbird](https://github.com/sunbird-tools/sunbird) too (a client mod for Discord Phoenix, akin to Vencord/Equicord)? I plan on packaging it once this gets merged. Equicord is also working on [Equicord 2](https://github.com/Equicord/Equicord-2), which is Equicord for Discord Phoenix (same question, also planing on it)
