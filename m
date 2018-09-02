From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-gettext-tools: init at 1.0.8
Date: Sun, 02 Sep 2018 03:52:56 +0000
Message-ID: <45926.c417903098@nixpkgs.nixlore.dev>
In-Reply-To: <45926@nixpkgs.nixlore.dev>
References: <45926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45926#issuecomment-417903098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45926&attempt_id=044d5410-5552-4fe8-8b13-ef0af97f6722)

The following builds were skipped because they don't evaluate on x86_64-linux: deepin.deeping-gettext-tools

Partial log (click to expand)
```
Cannot nix-instantiate `deepin.deeping-gettext-tools' because:
error: attribute 'deeping-gettext-tools' in selection path 'deepin.deeping-gettext-tools' not found

```
