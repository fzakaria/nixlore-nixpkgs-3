From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Tue, 23 Apr 2019 09:57:15 +0000
Message-ID: <59842.c485736869@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-485736869
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I dunno yet whether what corresponds to
> - `python3-pyqt5.qsci`
> - `python3-pyqt5.qtsql`
> - `python3-pyqt5.qtsvg`
> - `python3-pyqt5.qtwebkit`
> 
> is already included in `python3Packages.pyqt5`.

Python modules `PyQt5.Qsci`, `PyQt5.QtSql` and `PyQt5.QtSvg` are already importable in QGIS and seem to be provided by `/nix/store/8jkwfdn6hyw7sv464n1a6y5ddzjvzl15-python3.7-qscintilla-2.9.4`.

I don't know yet whether Python module `PyQt5.QtWebKit` is available in NixPkgs at all.
