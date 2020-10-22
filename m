From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sound broken in Firefox 72 (ALSA)
Date: Thu, 22 Oct 2020 02:04:24 +0000
Message-ID: <79310.c714174259@nixpkgs.nixlore.dev>
In-Reply-To: <79310@nixpkgs.nixlore.dev>
References: <79310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79310#issuecomment-714174259
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a pull request which fixes the issue. I tested it on an ALSA only system and had sound.

ALSA is not actively maintained according to this [cubeb/wiki/Backend-Support](https://github.com/kinetiknz/cubeb/wiki/Backend-Support), so I am unsure how well it works though but it probably works well enough for those wanting it.
