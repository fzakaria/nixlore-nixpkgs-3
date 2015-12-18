From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Improve and standardize input methods
Date: Fri, 18 Dec 2015 05:40:25 +0000
Message-ID: <11254.c165678782@nixpkgs.nixlore.dev>
In-Reply-To: <11254@nixpkgs.nixlore.dev>
References: <11254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11254#issuecomment-165678782
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I am stuck trying to make the `fcitx-qt5` plugin work with PyQt5 application (qutebrowser). 

I thought the problem was on the qutebrowser/pyqt5 side as `fcitx-qt5` works fine with normal Qt5 applications, so I tried to use the [wrapQtProgram](http://nixpaste.lbr.uno/uMY--Dl0) and calling the qutebrowser package with `qt5Libs.callPackage` but it didn't solve the issue.

What do you think could be the cause?
