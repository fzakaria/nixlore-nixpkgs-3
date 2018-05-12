From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dit: render issues (ncurses)
Date: Sat, 12 May 2018 01:49:05 +0000
Message-ID: <40305.c388521961@nixpkgs.nixlore.dev>
In-Reply-To: <40305@nixpkgs.nixlore.dev>
References: <40305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40305#issuecomment-388521961
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer no difference.

I'm using NixOS 18.03, which has `ncurses-6.0-20171125` and install dit from master, what has `ncurses-6.1`.

So could it be possible that the "libncurses version did not match the version of the ncurses headers." because dit uses the system version instead of the one specified as dependency?
