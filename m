From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.02 -> 17.07
Date: Sat, 30 Dec 2017 01:13:24 +0000
Message-ID: <33193.c354519404@nixpkgs.nixlore.dev>
In-Reply-To: <33193@nixpkgs.nixlore.dev>
References: <33193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33193#issuecomment-354519404
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never did. I think the problem starts here: https://github.com/leozide/leocad/blob/41c342f46f4e445caa8cf65f3151c51ed401782a/leocad.spec#L181

GCC is also hardcoded in few other places. Yeah, Qt5 would be much better!
