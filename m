From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki fails to launch with "No module named 'PyQt5.QtWebEngineWidgets'"
Date: Sun, 04 Aug 2019 09:31:19 +0000
Message-ID: <65623.c517987934@nixpkgs.nixlore.dev>
In-Reply-To: <65623@nixpkgs.nixlore.dev>
References: <65623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65623#issuecomment-517987934
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... only to be apparently replaced by https://github.com/NixOS/nixpkgs/issues/65399, although at least now it works when launched with

```
nix-shell -I nixpkgs=. -p qt5Full -p anki --run anki
```
