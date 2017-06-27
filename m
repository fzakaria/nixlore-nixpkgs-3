From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `zoom-us` fixes
Date: Tue, 27 Jun 2017 17:06:50 +0000
Message-ID: <26596.c311422547@nixpkgs.nixlore.dev>
In-Reply-To: <26596@nixpkgs.nixlore.dev>
References: <26596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26596#issuecomment-311422547
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How exactly does zoom-us work? We're now using zoom.us at work, and I'd like to be able to connect from my NixOS machine, but when I run `$(nix-build . -A zoom-us)/bin/zoom-us`, all I see is this in my terminal:

```
zoom started.
libGL error: unable to load driver: swrast_dri.so
libGL error: failed to load driver: swrast
Unrecognized OpenGL version
Unrecognized OpenGL version
```

No GUI or system dock icon appears.
