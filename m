From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build error with hardware.bumblebee.driver = "nouveau";
Date: Mon, 20 Mar 2017 10:23:48 +0000
Message-ID: <23628.c287721288@nixpkgs.nixlore.dev>
In-Reply-To: <23628@nixpkgs.nixlore.dev>
References: <23628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23628#issuecomment-287721288
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar i finally got around applying this, and after a reboot the x server keeps crashing, i suspect something different that's required got removed

i attached the 2 x11 log files i found in my system, please reopen the issue

[X.0.log.txt](https://github.com/NixOS/nixpkgs/files/854467/X.0.log.txt)

[X.0.log.old.txt](https://github.com/NixOS/nixpkgs/files/854468/X.0.log.old.txt)
