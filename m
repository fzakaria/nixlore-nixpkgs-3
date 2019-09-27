From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add useOzone and 'chromiumOzone' variant
Date: Fri, 27 Sep 2019 13:22:21 +0000
Message-ID: <61008.c535936574@nixpkgs.nixlore.dev>
In-Reply-To: <61008@nixpkgs.nixlore.dev>
References: <61008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61008#issuecomment-535936574
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm. I think broke evaluation with my merge:

```
attribute 'useVaapi' at /home/joerg/.cache/nix-review/pr-61008/nixpkgs/pkgs/applications/networking/browsers/chromium/default.nix:39:14 already defined at /home/joerg/.cache/nix-review/pr-61008/nixpkgs/pkgs/applications/networking/browsers/chromium/default.nix:39:14
```
