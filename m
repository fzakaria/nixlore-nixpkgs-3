From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.pyqt5 is broken on master
Date: Sun, 17 Jul 2016 18:11:09 +0000
Message-ID: <17045.c233195421@nixpkgs.nixlore.dev>
In-Reply-To: <17045@nixpkgs.nixlore.dev>
References: <17045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17045#issuecomment-233195421
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not familiar with `qmakehook`. It is already a `buildInput` of `pyqt5`.
There is a configure option to specify a specific `qmake`

> --qmake <FILE>
> Qt’s qmake program is used to determine how your Qt installation is laid out. Normally qmake is found on your PATH. This option can be used to specify a particular instance of qmake to use.
