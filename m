From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 10:45:42 +0000
Message-ID: <54834.c458494026@nixpkgs.nixlore.dev>
In-Reply-To: <54834@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#issuecomment-458494026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's not possible to use pyqt5 everywhere, I suggest having 4 packages: `python2.pkgs.qscintilla-qt4`, `python2.pkgs.qscintilla-qt5`, `python3.pkgs.qscintilla-qt4` and `python3.pkgs.qscintilla-qt5`.
