From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sat, 21 Apr 2018 20:18:17 +0000
Message-ID: <27257.c383326824@nixpkgs.nixlore.dev>
In-Reply-To: <27257@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#issuecomment-383326824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27257&attempt_id=b590ba7c-9847-4a0c-ba12-96ed01ca345c)

The following builds were skipped because they don't evaluate on x86_64-linux: zipkin-server

Partial log (click to expand)
```
Cannot nix-instantiate `zipkin-server' because:
[31;1merror:[0m attribute 'zipkin-server' in selection path 'zipkin-server' not found

```
