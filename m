From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.efl: 1.20.6 -> 1.20.7
Date: Tue, 20 Mar 2018 09:02:28 +0000
Message-ID: <37416.c374522713@nixpkgs.nixlore.dev>
In-Reply-To: <37416@nixpkgs.nixlore.dev>
References: <37416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37416#issuecomment-374522713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37416&attempt_id=078cd09f-3c24-4d5c-8a62-61f833ab998f)

Attempted: enlightenment.efl

Partial log (click to expand)
```
  CC       widget_preview_slideshow.o
  CCLD     widget_preview_slideshow
  CC       widget_preview_spinner.o
  CCLD     widget_preview_spinner
  CC       widget_preview_table.o
  CCLD     widget_preview_table
  CC       widget_preview_thumb.o
  CCLD     widget_preview_thumb
building of '/nix/store/4p5g41zwvjb4jaxlycxyp463inh5w1lc-efl-1.20.7.drv' timed out after 3600 seconds
error: build of '/nix/store/4p5g41zwvjb4jaxlycxyp463inh5w1lc-efl-1.20.7.drv' failed
```
