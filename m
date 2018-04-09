From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Mon, 09 Apr 2018 14:30:20 +0000
Message-ID: <38642.c379772226@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-379772226
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presently these changes, if I've implemented them right, gives:

```bash
error: undefined variable 'glibcLocales' at /data/GitHub/others/nixpkgs/pkgs/applications/misc/guake/default.nix:17:85
```

here's my modified default.nix file for guake: https://gist.github.com/a6f152183e58b3c10423efe3b77d1406.
