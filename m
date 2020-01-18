From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teeworlds: cmake instead of bam, oh joy! cleanup
Date: Sat, 18 Jan 2020 18:00:47 +0000
Message-ID: <77842.c575923662@nixpkgs.nixlore.dev>
In-Reply-To: <77842@nixpkgs.nixlore.dev>
References: <77842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77842#issuecomment-575923662
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also change `platforms` and `homepage` while we are at it?

```
platforms = stdenv.lib.platforms.linux;
homepage = "https://teeworlds.com/";
```
