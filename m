From: "nonsequitur" <nonsequitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Sun, 19 Nov 2017 23:35:02 +0000
Message-ID: <31470.c345559825@nixpkgs.nixlore.dev>
In-Reply-To: <31470@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#issuecomment-345559825
X-GitHub-Login: nonsequitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who want to run Electrum 3.0.2 now, here's a quick derivation with pinned dependencies:
https://gist.github.com/nonsequitur/1782996516bdf39b16e647842b1ae4cf
(The patch proposed in this PR still doesn't run on master: `xcb` not found)

Edit: Explicitly reference this PR.
