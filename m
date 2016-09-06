From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: runtime-generated.nix md5->sha256
Date: Tue, 06 Sep 2016 08:21:34 +0000
Message-ID: <18335.c244882281@nixpkgs.nixlore.dev>
In-Reply-To: <18335@nixpkgs.nixlore.dev>
References: <18335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18335#issuecomment-244882281
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I use md5 is because Runtime [contains a tag file with md5 sums](https://github.com/chris-martin/nixpkgs/blob/16fc6f2254aed359da32d774a82583309b3f1b39/pkgs/games/steam/build-runtime.py#L33). I'm not sure if it's really needed though.
