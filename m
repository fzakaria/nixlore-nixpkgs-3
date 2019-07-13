From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-box-editor: init at unstable-2019-07-12
Date: Sat, 13 Jul 2019 20:53:12 +0000
Message-ID: <64677.c511152905@nixpkgs.nixlore.dev>
In-Reply-To: <64677@nixpkgs.nixlore.dev>
References: <64677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64677#issuecomment-511152905
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qmake files lack an `INSTALLS` and a `target.path` so they don't install anything.

> https://doc.qt.io/qt-5/qmake-advanced-usage.html#installing-files
