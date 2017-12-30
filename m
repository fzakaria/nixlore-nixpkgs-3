From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.02 -> 17.07
Date: Sat, 30 Dec 2017 01:16:37 +0000
Message-ID: <33193.c354519575@nixpkgs.nixlore.dev>
In-Reply-To: <33193@nixpkgs.nixlore.dev>
References: <33193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33193#issuecomment-354519575
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko I think .spec is unrelated, only used for RPM builds?

The `[leocad.pro` file](https://github.com/leozide/leocad/blob/41c342f46f4e445caa8cf65f3151c51ed401782a/leocad.pro#L30) mentions g++... but only when using qt4 (?!) ?

So maybe qt5 will solve all our problems? *hopeful face*
