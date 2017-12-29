From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitschemeX11: init at 9.2
Date: Fri, 29 Dec 2017 03:39:47 +0000
Message-ID: <33100.r85909472@nixpkgs.nixlore.dev>
In-Reply-To: <33100@nixpkgs.nixlore.dev>
References: <33100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33100#pullrequestreview-85909472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
checking for stdlib.h... yes
checking for string.h... yes
checking for memory.h... yes
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking for native-code support... configure: error: unable to determine native-code type
builder for '/nix/store/3wdh0rgpmx1ww2vd0ngynb1dmmk9kcgh-mit-scheme-x11-9.2.drv' failed with exit code 1
error: build of '/nix/store/3wdh0rgpmx1ww2vd0ngynb1dmmk9kcgh-mit-scheme-x11-9.2.drv' failed
```
