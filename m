From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to mount a USB-connected Android device
Date: Sat, 25 Feb 2017 23:02:00 +0000
Message-ID: <23186.c282518968@nixpkgs.nixlore.dev>
In-Reply-To: <23186@nixpkgs.nixlore.dev>
References: <23186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23186#issuecomment-282518968
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a whole lot of

    detect failed: no MTP devices found

Normally when I plug my phone into a computer (e.g. an Ubuntu machine), I get this notification

![screenshot_20170225-175741](https://cloud.githubusercontent.com/assets/399718/23335470/3f4dec5a-fb84-11e6-8d7e-0ebdb2161597.png)

And then when I tap that, Android gives me some options, and one of them is enabling MTP.

With NixOS I get no such notification.

Can we make *that* happen?
