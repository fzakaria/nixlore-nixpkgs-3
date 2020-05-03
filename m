From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unar: 1.10.1 -> 1.10.7
Date: Sun, 03 May 2020 05:02:59 +0000
Message-ID: <86628.c623054570@nixpkgs.nixlore.dev>
In-Reply-To: <86628@nixpkgs.nixlore.dev>
References: <86628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86628#issuecomment-623054570
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using `7z` as my general unpacker and obviously needed a substitute. Someone mentioned `unar` which was probably just as riddled with exploits waiting to be taken advantage of as it hadn't been updated in years either, so this changes it to a recent, supported version.

Further to #86417 and #85780.
