From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sat, 21 Apr 2018 20:18:35 +0000
Message-ID: <27257.c383326837@nixpkgs.nixlore.dev>
In-Reply-To: <27257@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#issuecomment-383326837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27257&attempt_id=97c068b4-7af0-4992-8168-9fc6f52e6247)

The following builds were skipped because they don't evaluate on x86_64-darwin: zipkin-server

Partial log (click to expand)
```
Cannot nix-instantiate `zipkin-server' because:
error: attribute 'zipkin-server' in selection path 'zipkin-server' not found

```
