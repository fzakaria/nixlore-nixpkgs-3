From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 11:47:01 +0000
Message-ID: <54834.c458511149@nixpkgs.nixlore.dev>
In-Reply-To: <54834@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#issuecomment-458511149
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to upgrade pyqt4 to pyqt5 (tortoisehg, uses pyqscintilla) and failed. So I agree, let's leave `qscintilla` as qt4 one, and rather add `qscintilla-qt5` as a new package. It builds with python2 BTW.
