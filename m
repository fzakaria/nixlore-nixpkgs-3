From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: vmpk: 0.5.1 -> 0.6.2
Date: Tue, 10 Apr 2018 20:32:06 +0000
Message-ID: <33491.c380236910@nixpkgs.nixlore.dev>
In-Reply-To: <33491@nixpkgs.nixlore.dev>
References: <33491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33491#issuecomment-380236910
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pedrolcl Thanks for your help!

``echo $?`` after ``vmpk`` gives 1

This is the dir I found:
```
ls /nix/store/azm32682hbwk717y35b64sf6gbnxh8c3-drumstick-1.1.1/lib/drumstick
libdrumstick-rt-alsa-in.so  libdrumstick-rt-alsa-out.so  libdrumstick-rt-net-in.so  libdrumstick-rt-net-out.so  libdrumstick-rt-oss-in.so  libdrumstick-rt-oss-out.so
```
When I do
```
export DRUMSTICKRT=/nix/store/azm32682hbwk717y35b64sf6gbnxh8c3-drumstick-1.1.1/lib/drumstick
```
and run vmpk, it still reacts the same.
