From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zeal does not work
Date: Sat, 03 Jun 2017 18:55:13 +0000
Message-ID: <20368.c305994457@nixpkgs.nixlore.dev>
In-Reply-To: <20368@nixpkgs.nixlore.dev>
References: <20368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20368#issuecomment-305994457
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's really not ideal that one need to know about these things to use kde programs outside kde. Same problem for okular for instance (startup time is doubled+ also in that case in addition to lack of icons).

Seems like alot of kde programs is wrapped so one way would be to add a default value to QT_QPA_PLATFORMTHEME in those wrappers? I guess which value to use depends on what themes is available though so that might be a problem.

Unfortunately these kinds of problems seems to come up alot in nixos, at least for programs used outside their "native" desktop environment. Thunar outside xfce also lack alot of icons for instance.
