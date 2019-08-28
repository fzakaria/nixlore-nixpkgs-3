From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clonehero: init at 0.23.2.2
Date: Wed, 28 Aug 2019 21:14:41 +0000
Message-ID: <67643.c525925348@nixpkgs.nixlore.dev>
In-Reply-To: <67643@nixpkgs.nixlore.dev>
References: <67643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67643#issuecomment-525925348
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 ~It looks like the game requires pulseaudio~. After removing ``hardware.pulseaudio.enable = true`` from my ``configuration.nix`` I ran into the following problem:

![Screenshot from 2019-08-28 17:13:13](https://user-images.githubusercontent.com/382041/63893043-247ed200-c9b7-11e9-852a-f73f894d8e57.png)

I had the same issue before adding alsaLib, so I'll try to see if the game tries to load some other library when pulseaudio is not available.
