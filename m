From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.31.0 -> 1.32.0
Date: Tue, 22 May 2018 22:33:18 +0000
Message-ID: <40943.c391161820@nixpkgs.nixlore.dev>
In-Reply-To: <40943@nixpkgs.nixlore.dev>
References: <40943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40943#issuecomment-391161820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40943&attempt_id=6b5e3162-2f94-4b01-a01b-09affa38ebb3)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.nghttp2

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nghttp2' because:
[31;1merror:[0m attribute 'nghttp2' in selection path 'tests.nghttp2' not found

```
