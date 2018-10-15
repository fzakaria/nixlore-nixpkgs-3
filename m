From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] A few python package updates
Date: Mon, 15 Oct 2018 10:15:40 +0000
Message-ID: <48452.c429789251@nixpkgs.nixlore.dev>
In-Reply-To: <48452@nixpkgs.nixlore.dev>
References: <48452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48452#issuecomment-429789251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48452&attempt_id=9337ad1d-d08e-4885-856b-36e9a1a6ebda)

Attempted: ntfy, octoprint, python27Packages.emoji, python27Packages.jsonrpclib, python27Packages.ntfy, python36Packages.emoji, python36Packages.ntfy

Partial log (click to expand)
```
Requirement already satisfied: futures in /nix/store/z6552dkc0xdn88bx99jrybr6cfjjc9l4-python2.7-futures-3.2.0/lib/python2.7/site-packages (from OctoPrint==1.3.8) (3.2.0)
Requirement already satisfied: sarge<0.2,>=0.1.4 in /nix/store/a139yc82dihy55h9l5rdw7ispf03ax2r-python2.7-sarge-0.1.5.post0/lib/python2.7/site-packages (from OctoPrint==1.3.8) (0.1.5.post0)
Requirement already satisfied: PyYAML in /nix/store/yblqkbzcsj7dggdfb1amm0qwbdqsjwsl-python2.7-PyYAML-3.13/lib/python2.7/site-packages (from OctoPrint==1.3.8) (3.13)
Requirement already satisfied: feedparser<5.3,>=5.2.1 in /nix/store/2q0kr33cpkhk3d7w3a8d19mxvgqvfn20-python2.7-feedparser-5.2.1/lib/python2.7/site-packages (from OctoPrint==1.3.8) (5.2.1)
Requirement already satisfied: websocket-client in /nix/store/2vx3gvxxd2yc6jfzxnc6f3hh70i7k6fk-python2.7-websocket_client-0.51.0/lib/python2.7/site-packages (from OctoPrint==1.3.8) (0.51.0)
Collecting appdirs>=1.4.0 (from OctoPrint==1.3.8)
  Could not find a version that satisfies the requirement appdirs>=1.4.0 (from OctoPrint==1.3.8) (from versions: )
No matching distribution found for appdirs>=1.4.0 (from OctoPrint==1.3.8)
builder for '/nix/store/kyqcfspspki76pl3cjjhbhdcpj6iiqgy-OctoPrint-1.3.8.drv' failed with exit code 1
error: build of '/nix/store/kyqcfspspki76pl3cjjhbhdcpj6iiqgy-OctoPrint-1.3.8.drv' failed
```
