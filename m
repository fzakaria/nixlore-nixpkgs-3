From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.22.1 -> 0.22.2
Date: Tue, 20 Mar 2018 14:23:57 +0000
Message-ID: <37367.c374616223@nixpkgs.nixlore.dev>
In-Reply-To: <37367@nixpkgs.nixlore.dev>
References: <37367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37367#issuecomment-374616223
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Is this error legit?
```
$ ./emixer
./emixer: symbol lookup error: /nix/store/39ifv3aw047n5igdss5ymzsrwz2vql4h-alsa-lib-1.1.5/lib/libasound.so.2: undefined symbol: snd_timer_stArt, version ALSA_0.9
```

This does not show on my NixOS system. I have `pulseaudio` enabled.
