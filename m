From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: add avxSupport option
Date: Wed, 13 May 2020 23:29:26 +0000
Message-ID: <87546.c628298315@nixpkgs.nixlore.dev>
In-Reply-To: <87546@nixpkgs.nixlore.dev>
References: <87546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546#issuecomment-628298315
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Oh interesting! Updated the PR to default to `false` instead, since it seems we all feel that makes more sense as a default. It could always be changed later down the line once AVX support is more widespread.

Or at least better documented… slightly contradictory reports, slightly unclear Intel documentation…
