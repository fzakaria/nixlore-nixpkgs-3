From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qscintilla: revert bump to fix the build
Date: Wed, 02 May 2018 23:54:25 +0000
Message-ID: <39860.c386156061@nixpkgs.nixlore.dev>
In-Reply-To: <39860@nixpkgs.nixlore.dev>
References: <39860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39860#issuecomment-386156061
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of reverting, I would much rather that we keep a separate ```qscintilla-qt4``` around for 2.9 (several pyqt4 programs depend on qscintilla) and then keep the move to 2.10 around for qt5.
