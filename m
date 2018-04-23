From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Mon, 23 Apr 2018 09:22:16 +0000
Message-ID: <26508.c383511029@nixpkgs.nixlore.dev>
In-Reply-To: <26508@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#issuecomment-383511029
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.26508&attempt_id=f3fb13ce-f982-48a0-9fd6-e8870ec4ee68)

The following builds were skipped because they don't evaluate on x86_64-linux: peercoin

Partial log (click to expand)
```
Cannot nix-instantiate `peercoin' because:
error: attribute 'peercoin' in selection path 'peercoin' not found

```
