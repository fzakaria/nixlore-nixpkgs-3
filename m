From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Wed, 12 Apr 2017 18:39:13 +0000
Message-ID: <24844.c293669846@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-293669846
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One example that I can remember is scanner drivers (sane). For example on my system:

```
LD_LIBRARY_PATH=/nix/store/4m8l0zzdyl5lynsdx5gjml07zplph9gl-sane-config/lib/sane:/run/opengl-driver/lib:/run/opengl-driver-32/lib
```

I have a `libglvnd` branch in progress but wanted to wait some more until Fedora ships its support.
