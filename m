From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: enable vaapi/hw-accel
Date: Tue, 19 Mar 2019 03:37:37 +0000
Message-ID: <57837.c474186047@nixpkgs.nixlore.dev>
In-Reply-To: <57837@nixpkgs.nixlore.dev>
References: <57837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57837#issuecomment-474186047
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a crash to desktop whenever I click on any of the links on [this site](https://x265.com/hevc-video-files/). The same does not happen with unstable.

Doesn't crash for me, but vaapi doesn't seem to work at all

```
ERROR:vaapi_wrapper.cc(327)] vaInitialize failed: unknown libva error
```

This happens on my PC with nvidia card, as well as on my laptop with intel GPU
