From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: no pulseaudio by default
Date: Fri, 16 Feb 2018 16:08:35 +0000
Message-ID: <35041.c366279029@nixpkgs.nixlore.dev>
In-Reply-To: <35041@nixpkgs.nixlore.dev>
References: <35041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35041#issuecomment-366279029
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR does not even make it easier to run a system without pulseaudio running.

Please elaborate. Running without pulseaudio is the default. What can be easier?

> In the case of pulseaudio, there is not even a big change in closure size.

Well, maybe not in NixOS, but in SLNOS there is a big change, because pulseaudio libs require systemd, dbus and deps.

>  rebuilds

It is true that if you want to have pulseaudio you will have to rebuild some of packages yourself after this PR. I think this is a good thing, as it makes it harder to shoot yourself in the foot.
