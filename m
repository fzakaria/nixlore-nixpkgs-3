From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: Ensure references to go are removed from docker-containerd
Date: Mon, 11 Jun 2018 16:37:23 +0000
Message-ID: <41849.c396306214@nixpkgs.nixlore.dev>
In-Reply-To: <41849@nixpkgs.nixlore.dev>
References: <41849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41849#issuecomment-396306214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41849&attempt_id=3aa3d923-faeb-467c-a00b-f703ed15cf79)

Attempted: docker

Partial log (click to expand)
```
these paths will be fetched (6.64 MiB download, 36.31 MiB unpacked):
  /nix/store/cl6n8hc8cq50308lzfa7z3q39ih7a0az-docker-18.03.1-ce
copying path '/nix/store/cl6n8hc8cq50308lzfa7z3q39ih7a0az-docker-18.03.1-ce' from 'https://cache.nixos.org'...
/nix/store/cl6n8hc8cq50308lzfa7z3q39ih7a0az-docker-18.03.1-ce
```
