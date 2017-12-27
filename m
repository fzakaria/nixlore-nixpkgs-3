From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Wed, 27 Dec 2017 12:16:40 +0000
Message-ID: <12847.c354105695@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-354105695
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jerith666 I just tried to run `gnome3.evolution-with-plugins` from your fork. Unfortunately it fails because of some opengl symbol x__X

```
/home/gilligan/.nix-profile/bin/evolution: symbol lookup error: /run/opengl-driver/lib/libGL.so.1: undefined symbol: drmGetDevices2
```
Would love to give it a try. If I can get it to work i'd love to try to somehow move this forward to land a PR
