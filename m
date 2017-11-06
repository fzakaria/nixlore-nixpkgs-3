From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Truecrypt(?) fails to build on nixos-unstable
Date: Mon, 06 Nov 2017 19:25:18 +0000
Message-ID: <29232.c342257668@nixpkgs.nixlore.dev>
In-Reply-To: <29232@nixpkgs.nixlore.dev>
References: <29232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29232#issuecomment-342257668
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm hitting this:

```
truecrypt: symbol lookup error: /run/opengl-driver/lib/libGL.so.1: undefined symbol: drmGetDevices2
```

But as `cryptsetup` can mount truecrypt volumes, I'm good to go.
