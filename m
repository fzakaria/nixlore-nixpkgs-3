From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB sound card is not detected after updating 19.09 channel
Date: Sun, 01 Dec 2019 10:45:18 +0000
Message-ID: <73531.c560090691@nixpkgs.nixlore.dev>
In-Reply-To: <73531@nixpkgs.nixlore.dev>
References: <73531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73531#issuecomment-560090691
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with nixpkgs `19.09.1292.e1843646b04`.

I've noticed this message in the log when I replug the device:
`systemd-udevd[2620]: 3-1: Failed to process device, ignoring: No such file or directory`.

There is no such message on nixpkgs revision without this problem. 

UPD: it might be related to the fact that I replug it and there doesn't seem to be such error on boot (with the device already plugged in)
