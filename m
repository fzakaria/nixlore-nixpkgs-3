From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl-gui: init at 0.4
Date: Sun, 08 Dec 2019 17:36:34 +0000
Message-ID: <69343.c562972837@nixpkgs.nixlore.dev>
In-Reply-To: <69343@nixpkgs.nixlore.dev>
References: <69343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69343#issuecomment-562972837
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing for me with:
```
builder for '/nix/store/jqn38icyy79rd0l3whwkdav3ddmn4ih2-python2.7-youtube-dl-gui-0.4.drv' failed with exit code 1; last 10 log lines:
  unpacking sources
  unpacking source archive /nix/store/77qdqidp5adszh8p86xgm26wwdmki2kc-source
  source root is source
  setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/youtube_dl_gui/widgets.py
  patching sources
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  No module named wx
cannot build derivation '/nix/store/c55bf68ads4q1vmk8031fc27d42znq1k-env.drv': 1 dependencies couldn't be built
```
