From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Manual: misleading description for '' multi-line quotes
Date: Fri, 29 Apr 2016 17:45:36 +0000
Message-ID: <15076.c215827389@nixpkgs.nixlore.dev>
In-Reply-To: <15076@nixpkgs.nixlore.dev>
References: <15076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15076#issuecomment-215827389
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to explain it differently:
in this `preceding whitespace is automatically stripped from each line`

`automatically` seems redundant to me, so it's like saying this: 

`preceding whitespace is stripped from each line`

I'll get a PR shortly with an attempted "fix".
