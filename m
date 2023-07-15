From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netsurf: broken functionality
Date: Sat, 15 Jul 2023 22:57:47 +0000
Message-ID: <54506.c1636908059@nixpkgs.nixlore.dev>
In-Reply-To: <54506@nixpkgs.nixlore.dev>
References: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506#issuecomment-1636908059
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(netsurf.browser.override { uilib = "framebuffer"; }).overrideAttrs (old: { env.NIX_CFLAGS_COMPILE = "-fcommon"; })
```
