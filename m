From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdc1394: 2.2.5 -> 2.2.6
Date: Fri, 24 May 2019 14:45:53 +0000
Message-ID: <61848.r241783430@nixpkgs.nixlore.dev>
In-Reply-To: <61848@nixpkgs.nixlore.dev>
References: <61848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61848#pullrequestreview-241783430
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nix-review pr 61848` [1](https://github.com/Mic92/nix-review)

  1 package failed to build:
- meguca

  21 package were build:
- cantata
  - coriander
  - ffmpeg-full
  - handbrake
  - hydron
  - libdc1394
  - libsForQt5.phonon-backend-vlc
  - libsForQt5.vlc
  - libsForQt511.phonon-backend-vlc
  - libsForQt511.vlc
  - liquidsoap
  - megaglest
  - minitube
  - obs-linuxbrowser
  - obs-studio
  - olive-editor
  - phonon-backend-vlc
  - python27Packages.pydub
  - python37Packages.pydub
  - soundkonverter
  - tribler

---
meguca was already failing before on Hydra

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
