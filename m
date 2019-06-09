From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re2: 20140304 -> 20190401
Date: Sun, 09 Jun 2019 10:50:25 +0000
Message-ID: <62335.c500202860@nixpkgs.nixlore.dev>
In-Reply-To: <62335@nixpkgs.nixlore.dev>
References: <62335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62335#issuecomment-500202860
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build re2 dnsdist
(I can't test darwin otherwise)
- - -
Chromium build logs show that the `re2` input isn't used, and we have a comment there
> \# "re2" # fails with linker errors

so I think it's safe in that respect.  Perhaps now we would be able to use our re2 in chromium, but perhaps there's not too much motivation with the library being small (relatively to chromium).  /cc chromium maintainers: @bendlas, @ivan.
