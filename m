From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Fri, 18 Dec 2015 14:51:52 +0000
Message-ID: <11254.c165795810@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-165795810
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ericsagnes Currently, PyQt5 in Nixpkgs is built with Qt 5.4, so it isn't going to be compatible with `fcitx-qt5` built with Qt 5.5. This is a pretty common problem with Qt plugins. Perhaps the maintainers (@svanderburg @iyzsong) can tell us if PyQt5 can be upgraded to Qt 5.5? It would be best if we could add it to `qt5LibsFun` so that there would always be a version of PyQt5 available for every version of Qt 5 in Nixpkgs.
