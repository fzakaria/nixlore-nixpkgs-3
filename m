From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhab: init at 2.5.9 and NixOS module [WIP]
Date: Fri, 30 Apr 2021 01:33:05 +0000
Message-ID: <63814.c829735843@nixpkgs.nixlore.dev>
In-Reply-To: <63814@nixpkgs.nixlore.dev>
References: <63814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63814#issuecomment-829735843
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 2021 bump. Openhab 3 is out now, and I\'d love to have that.

So I have some good and some not-quite-so-good news about this.

I moved to OH3 some time ago and have a fully functioning module that handles both versions as well as package defs for both v2 and v3.

The not-quite-so-good news is that it's rather opinionated and made for *my* needs which means that the thought of
getting that properly upstreamed and subsequently having to rejig my own config based on the inevitable changes isn't
exactly a nice thought.

There is tons of value to getting all this upstream of course. I'm just wondering if we should push it in as-is for 21.05 but
tag it as "I know this is in a NixOS production release but it's likely to change".
