From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.qcef: remove
Date: Tue, 26 May 2020 16:53:06 +0000
Message-ID: <88905.r418493759@nixpkgs.nixlore.dev>
In-Reply-To: <88905@nixpkgs.nixlore.dev>
References: <88905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88905#pullrequestreview-418493759
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ rg 'qcef'
pkgs/applications/audio/netease-cloud-music/default.nix
34:    deepin.qcef
71:      --set QCEF_INSTALL_PATH "${deepin.qcef}/lib/qcef"
```

Looks like you missed a reverse dependency.
