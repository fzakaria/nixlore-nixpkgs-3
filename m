From: "arapov" <arapov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Sat, 14 Nov 2020 12:32:31 +0000
Message-ID: <32084.c727201071@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727201071
X-GitHub-Login: arapov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this issue today. It would be nice to document this behaviour somehow .... I replaced fetchpatch() with fetchurl() and it did the trick for me.
