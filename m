From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VCV Rack build broken
Date: Thu, 24 Oct 2019 09:39:25 +0000
Message-ID: <71189.c545836599@nixpkgs.nixlore.dev>
In-Reply-To: <71189@nixpkgs.nixlore.dev>
References: <71189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71189#issuecomment-545836599
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@573 this works, no need to use extra nix magic:

```
nix-shell -I nixpkgs=https://github.com/Moredread/nixpkgs/archive/66eb70321a05c0584bb1b55dcdbe5e3a1f3d24b6.tar.gz -p vcv-rack
```
