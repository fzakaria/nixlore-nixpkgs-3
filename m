From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-gitlab: 1.15.0 -> 2.2.0
Date: Sat, 02 May 2020 02:25:02 +0000
Message-ID: <86269.c622655516@nixpkgs.nixlore.dev>
In-Reply-To: <86269@nixpkgs.nixlore.dev>
References: <86269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86269#issuecomment-622655516
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does 3 commits sound good to you?

Either
- `re-format with nixfmt` be60e99ffb13462284a40db179065c06cd847e28
- `1.15.0 -> 2.0.0` a27308cf473a2d078abf41c16ea225a366815fb9
- `2.0.0 -> 2.2.0` 7cceb71ed740831ed7f0a5190969a4f5e2d3b9f1 + 548bb89f8e78c188f0eb9981087c8fb98b4b470f + a7706508276dbb85f0e562a729c18ce755b6d4f9 squashed

or
- `re-format with nixfmt` be60e99ffb13462284a40db179065c06cd847e28
- `1.15.0 -> 2.0.1` a27308cf473a2d078abf41c16ea225a366815fb9 + 7cceb71ed740831ed7f0a5190969a4f5e2d3b9f1 squashed
- `2.0.1 -> 2.2.0` 548bb89f8e78c188f0eb9981087c8fb98b4b470f + a7706508276dbb85f0e562a729c18ce755b6d4f9 squashed

make most sense, if not all 5 commits shall be preserved.
