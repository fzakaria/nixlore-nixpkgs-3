From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] linuxkit-builder
Date: Thu, 19 Oct 2017 07:47:37 +0000
Message-ID: <29628.c337827082@nixpkgs.nixlore.dev>
In-Reply-To: <29628@nixpkgs.nixlore.dev>
References: <29628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29628#issuecomment-337827082
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh I can provide logs once I get some free time that’s not in the middle of the night, but essentially `NIX_REMOTE=` in the `env` file broke things for me, since my system expects a value of `daemon`.

FWIW I’m similarly unable to build remotely on @LnL7’s nix-docker atm. IIRC that, at least, works on my personal machine (I’m trying on my work machine tonight).

Feel free to ping me on IRC if you get restless or I get forgetful. I’ll get a push notification :smile:. I’m super excited at the prospects here... thanks!
