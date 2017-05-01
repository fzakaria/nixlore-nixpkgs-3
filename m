From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Kgpg: Added gnupg1 as runtime dependency
Date: Mon, 01 May 2017 14:55:12 +0000
Message-ID: <25356.c298348037@nixpkgs.nixlore.dev>
In-Reply-To: <25356@nixpkgs.nixlore.dev>
References: <25356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25356#issuecomment-298348037
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is a Qt-based program, please use `makeQtWrapper` and `wrapQtProgram` instead.

(In fact, it should already be using those, but I probably forgot to wrap it when it was upgraded from Qt 4 to Qt 5.)
