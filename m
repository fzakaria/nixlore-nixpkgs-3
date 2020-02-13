From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inter: 3.11 -> 3.12
Date: Thu, 13 Feb 2020 20:28:05 +0000
Message-ID: <79959.c585956255@nixpkgs.nixlore.dev>
In-Reply-To: <79959@nixpkgs.nixlore.dev>
References: <79959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79959#issuecomment-585956255
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this! Looks like they have a few variants to choose from-- Hinted ("for Windows") variants, ... err, here's the listing:

https://gist.github.com/dtzWill/e956d2f197404acb5059e43c1ead3533

Not sure why Mac's unzip is behaving different (!) but glad it did because we should make an intentional choice here :).

Hinted version seems the way to go? But upstream's instructions for Linux are to use unhinted-- I'm thinking user's font settings can choose to ignore hinting information and font size doesn't seem a significant concern (for Desktop use).

Thoughts/input welcome, may want to be more particular than just this choice...
