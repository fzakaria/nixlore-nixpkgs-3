From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.{go-dbus-generator;dbus-factory}: remove
Date: Tue, 26 May 2020 16:50:01 +0000
Message-ID: <88954.r418491368@nixpkgs.nixlore.dev>
In-Reply-To: <88954@nixpkgs.nixlore.dev>
References: <88954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88954#pullrequestreview-418491368
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ rg 'go-dbus-generator'
pkgs/desktops/deepin/dbus-factory/default.nix
5:, go-dbus-generator
23:    go-dbus-generator
```

Looks like you missed a reverse dependency.
