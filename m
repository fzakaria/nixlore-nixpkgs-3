From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: init at 2017-04-16
Date: Fri, 09 Feb 2018 22:47:14 +0000
Message-ID: <34566.c364591591@nixpkgs.nixlore.dev>
In-Reply-To: <34566@nixpkgs.nixlore.dev>
References: <34566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34566#issuecomment-364591591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34566&attempt_id=b5dad368-2961-4500-b706-0d9b10769b1c)

Partial log (click to expand)
```
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 283 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 642 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 1001 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 2345 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 5581 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 9423 ms
warning: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7); retrying in 21291 ms
error: unable to download 'http://192.168.0.203:32062/nix-cache-info': Couldn't connect to server (7)
```
