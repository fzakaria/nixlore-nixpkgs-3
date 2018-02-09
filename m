From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Fri, 09 Feb 2018 02:05:42 +0000
Message-ID: <34756.c364312757@nixpkgs.nixlore.dev>
In-Reply-To: <34756@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#issuecomment-364312757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34756&attempt_id=e92ba709-86cd-4e83-9d4f-454a347ebfbf)

Partial log (click to expand)
```
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 266 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 636 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 1216 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 2051 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 4163 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 9337 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 19584 ms
error: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7)
```
