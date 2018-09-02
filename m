From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gettext-tools: init at 1.0.8
Date: Sun, 02 Sep 2018 03:52:34 +0000
Message-ID: <45926.c417903090@nixpkgs.nixlore.dev>
In-Reply-To: <45926@nixpkgs.nixlore.dev>
References: <45926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45926#issuecomment-417903090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45926&attempt_id=9b419715-a87c-491e-a7b2-ed595e8582d7)

The following builds were skipped because they don't evaluate on aarch64-linux: deepin.deeping-gettext-tools

Partial log (click to expand)
```
Cannot nix-instantiate `deepin.deeping-gettext-tools' because:
error: attribute 'deeping-gettext-tools' in selection path 'deepin.deeping-gettext-tools' not found

```
