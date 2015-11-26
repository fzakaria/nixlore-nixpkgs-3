From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Thu, 26 Nov 2015 01:52:21 +0000
Message-ID: <11254.c159778176@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-159778176
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong I updated the commit, could you try again? 
The new path of `fcitx-qt5` is `kf5Packages.fcitx-qt5`.

@ttuegel Thanks for the information. The updated module works fine with `kf5Packages.quassel_client` but fails with `qutebrowser` that is using `pyqt5`. Am I missing something in the derivation?
