From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays should not require default.nix
Date: Sat, 07 Oct 2017 00:58:26 +0000
Message-ID: <30159.c334899844@nixpkgs.nixlore.dev>
In-Reply-To: <30159@nixpkgs.nixlore.dev>
References: <30159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30159#issuecomment-334899844
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the same technical details, I get:

``` shell
$ nix-prefetch-url -A wget.src
error: getting status of ‘/home/u/default.nix’: No such file or directory
```
