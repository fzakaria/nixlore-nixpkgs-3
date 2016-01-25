From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fake Xcode derivation
Date: Mon, 25 Jan 2016 14:00:47 +0000
Message-ID: <12604.c174516778@nixpkgs.nixlore.dev>
In-Reply-To: <12604@nixpkgs.nixlore.dev>
References: <12604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12604#issuecomment-174516778
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar sure, but I'd focus my shrinking efforts on the thing adding 99% of the new space automatically rather than the thing adding a kilobyte or two at a time, with human intervention. Humans are pretty bad at producing tons of data by hand. There's a cost to moving small scripts out of the repo (maintaining the hashes and so on), and when they're (small) core build scripts used by everything else, keeping them in the repo doesn't seem that bad to me. Or would you move cc-wrapper and the stdenv's setup.sh out of the repo too?
