From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some user services have undeclared dependencies on X
Date: Sun, 12 Feb 2017 02:00:53 +0000
Message-ID: <22670.c279190491@nixpkgs.nixlore.dev>
In-Reply-To: <22670@nixpkgs.nixlore.dev>
References: <22670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22670#issuecomment-279190491
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know about that - I have some done some work here to make the kde services systemd activatable via dbus and use the new units in 232 to work like what Martin mentions in that PR but it is still very much work in progress and most definitely will not make it for 17.03.
