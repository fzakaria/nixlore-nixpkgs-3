From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmcrypt: Fixed missing nmedit on darwin
Date: Mon, 30 May 2016 21:01:07 +0000
Message-ID: <15775.c222554044@nixpkgs.nixlore.dev>
In-Reply-To: <15775@nixpkgs.nixlore.dev>
References: <15775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15775#issuecomment-222554044
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is no platform defined yet, do you know what's the default platform? And can we just set `platforms = stdenv.lib.platforms.all`?
