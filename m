From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Aberoth libGL problem
Date: Sun, 25 Oct 2015 22:58:07 +0000
Message-ID: <10526.c150984868@nixpkgs.nixlore.dev>
In-Reply-To: <10526@nixpkgs.nixlore.dev>
References: <10526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10526#issuecomment-150984868
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe this is stupid issue, I had the same one, but figured it out eventually (had I just searched for recent steam issues in this repository, I would have found the solution faster).

Could this be documented somewhere or an error message thrown if you are on 64 bit PC trying to install steam without `hardware.opengl.driSupport32Bit = true` set?
