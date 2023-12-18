From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight doesn't work
Date: Mon, 18 Dec 2023 22:48:28 +0000
Message-ID: <59421.c1861813144@nixpkgs.nixlore.dev>
In-Reply-To: <59421@nixpkgs.nixlore.dev>
References: <59421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59421#issuecomment-1861813144
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to write on every `/sys/class/leds/*/brightness`

```sh
sudo sh -c 'for led in /sys/class/leds/*/brightness; do echo 1 > $led; done'
```

It changed nothing
