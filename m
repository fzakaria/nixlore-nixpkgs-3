From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qscintilla: 2.9.4 -> 2.10.3
Date: Sat, 21 Apr 2018 05:01:39 +0000
Message-ID: <37330.c383268107@nixpkgs.nixlore.dev>
In-Reply-To: <37330@nixpkgs.nixlore.dev>
References: <37330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37330#issuecomment-383268107
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all for getting rid of qt4 but it looks like there are a few applications that need it and will break as a consequence. We are not carrying pyqt5 so all the python Qt apps will break.
