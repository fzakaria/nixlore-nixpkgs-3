From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.31.0 -> 1.32.0
Date: Tue, 22 May 2018 22:33:21 +0000
Message-ID: <40943.c391161838@nixpkgs.nixlore.dev>
In-Reply-To: <40943@nixpkgs.nixlore.dev>
References: <40943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40943#issuecomment-391161838
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40943&attempt_id=e5bdd178-7754-4f88-8884-747cb121e4ec)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.nghttp2

Partial log (click to expand)
```
Cannot nix-instantiate `tests.nghttp2' because:
error: attribute 'nghttp2' in selection path 'tests.nghttp2' not found

```
