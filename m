From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qscintilla: 2.9.4 -> 2.10.3
Date: Sat, 21 Apr 2018 02:18:58 +0000
Message-ID: <37330.c383260201@nixpkgs.nixlore.dev>
In-Reply-To: <37330@nixpkgs.nixlore.dev>
References: <37330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37330#issuecomment-383260201
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like qtscintilla-qt4 is now broken. I wonder if we can just get rid of it with qt4 deprecation? #33248

https://hydra.nixos.org/job/nixpkgs/trunk/qscintilla.x86_64-darwin
