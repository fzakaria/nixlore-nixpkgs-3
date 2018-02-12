From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Mon, 12 Feb 2018 15:52:19 +0000
Message-ID: <34822.c364965223@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-364965223
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hardware.pulseaudio.enable = true;`

Instead you can also try to run `firefox` under `apulse`.
