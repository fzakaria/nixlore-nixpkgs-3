From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus: cannot change preferences for input methods
Date: Mon, 19 Dec 2016 17:59:51 +0000
Message-ID: <21180.c268032869@nixpkgs.nixlore.dev>
In-Reply-To: <21180@nixpkgs.nixlore.dev>
References: <21180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21180#issuecomment-268032869
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Unfortunately, that wasn't as revealing as I had hoped. Looking around for similar errors, it seems that `dconf` produces this sort of error when it can't find the appropriate schemas, so I'm going to check that next.
