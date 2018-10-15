From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] staruml: fix download URL
Date: Mon, 15 Oct 2018 08:39:50 +0000
Message-ID: <48451.c429757177@nixpkgs.nixlore.dev>
In-Reply-To: <48451@nixpkgs.nixlore.dev>
References: <48451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48451#issuecomment-429757177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48451&attempt_id=bec5806a-de94-46c8-af66-3008d4ff4d2f)

Attempted: staruml.src

Partial log (click to expand)
```
  /nix/store/gkzw2a5lygmjn7bxnj4sjr79ybg8ln47-gzip-1.9
copying path '/nix/store/gkzw2a5lygmjn7bxnj4sjr79ybg8ln47-gzip-1.9' from 'https://nix-cache.s3.amazonaws.com'...
copying path '/nix/store/6wm0g6b6xwnx3qccn5af5mb3x8ksk035-stdenv-linux' from 'https://nix-cache.s3.amazonaws.com'...
building '/nix/store/w8fhc5rz3f18dsggfcs601h32s79fp22-StarUML-v2.8.1-64-bit.deb.drv'...

trying https://s3.amazonaws.com/staruml-bucket/releases-v2/StarUML-v2.8.1-64-bit.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 41.5M  100 41.5M    0     0  52.5M      0 --:--:-- --:--:-- --:--:-- 52.4M
/nix/store/hgfsgcjzsagi3dwki1h9aapwzbfgdf2x-StarUML-v2.8.1-64-bit.deb
```
