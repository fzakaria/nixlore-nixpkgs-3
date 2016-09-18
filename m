From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox can't find libnotify.so.4, falls back to XUL popups
Date: Sun, 18 Sep 2016 21:25:43 +0000
Message-ID: <18712.c247881748@nixpkgs.nixlore.dev>
In-Reply-To: <18712@nixpkgs.nixlore.dev>
References: <18712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18712#issuecomment-247881748
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drdaeman: thanks a lot for finding a solution!

Do you have any idea why the same approach wouldn't work for thunderbird? (It's easiest to try `$LD_LIBRARY_PATH`, as that doesn't require a costly rebuild.)
