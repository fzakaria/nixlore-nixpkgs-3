From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LilyPond
Date: Fri, 09 Oct 2015 12:33:10 +0000
Message-ID: <10290.c146853944@nixpkgs.nixlore.dev>
In-Reply-To: <10290@nixpkgs.nixlore.dev>
References: <10290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10290#issuecomment-146853944
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to set `--argv0 "$f"` in most cases, which I just did in `master` and `release-15.09`.
