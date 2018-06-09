From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello-unfree: init at 1.0
Date: Sat, 09 Jun 2018 18:55:29 +0000
Message-ID: <41763.c395991049@nixpkgs.nixlore.dev>
In-Reply-To: <41763@nixpkgs.nixlore.dev>
References: <41763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41763#issuecomment-395991049
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build:
```
building '/nix/store/4k420gw03fkl9yz8jv1yn09h291vi6q7-example-unfree-package-1.0.drv'...
unpacking sources
variable $src or $srcs should point to the source
builder for '/nix/store/4k420gw03fkl9yz8jv1yn09h291vi6q7-example-unfree-package-1.0.drv' failed with exit code 1
```
