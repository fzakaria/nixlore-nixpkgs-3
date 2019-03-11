From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.0.1 -> 1.1.0
Date: Mon, 11 Mar 2019 22:35:25 +0000
Message-ID: <57364.c471767098@nixpkgs.nixlore.dev>
In-Reply-To: <57364@nixpkgs.nixlore.dev>
References: <57364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57364#issuecomment-471767098
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

that is odd, I get the same hashes with nix-prefetch-git
```
$ nix-prefetch-git https://github.com/oschwald/geoip2-golang --rev v1.1.0 2>/dev/null
{
  "url": "https://github.com/oschwald/geoip2-golang",
  "rev": "5b1dc16861f81d05d9836bb21c2d0d65282fc0b8",
  "date": "2017-04-23T14:58:58-07:00",
  "sha256": "0v698bzs8lb59cqpsa9cf4sl8rdsvnnmaravhbfn6g6i511ppclr",
  "fetchSubmodules": false
}
```
```
$ nix-prefetch-git https://github.com/oschwald/maxminddb-golang --rev 26fe5ace1c70 2>/dev/null
{
  "url": "https://github.com/oschwald/maxminddb-golang",
  "rev": "26fe5ace1c706491c2936119e1dc69c1a9c04d7f",
  "date": "2017-09-01T06:40:56-07:00",
  "sha256": "1i6d935f3cv9djpjvc2ibh8aps8jqvg454b9pkwg2h98al759ggk",
  "fetchSubmodules": false
}
```
