From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sat, 21 Apr 2018 20:18:28 +0000
Message-ID: <27257.c383326831@nixpkgs.nixlore.dev>
In-Reply-To: <27257@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#issuecomment-383326831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27257&attempt_id=c7868eb5-3615-479a-8fae-2f2375e1f333)

The following builds were skipped because they don't evaluate on aarch64-linux: zipkin-server

Partial log (click to expand)
```
Cannot nix-instantiate `zipkin-server' because:
[31;1merror:[0m attribute 'zipkin-server' in selection path 'zipkin-server' not found

```
