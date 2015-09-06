From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spacefm: warnings on startup, missing dependencies, thumbnails don't work
Date: Sun, 06 Sep 2015 16:51:10 +0000
Message-ID: <9678.c138099520@nixpkgs.nixlore.dev>
In-Reply-To: <9678@nixpkgs.nixlore.dev>
References: <9678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9678#issuecomment-138099520
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turning on the at-spi2-core service fixes the accessibility warning.

```
  services.gnome3.at-spi2-core.enable = true;
```
