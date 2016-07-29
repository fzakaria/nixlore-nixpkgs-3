From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt55.fcitx-qt5 don't build qt5 plugin folder
Date: Fri, 29 Jul 2016 15:25:19 +0000
Message-ID: <17252.c236210838@nixpkgs.nixlore.dev>
In-Reply-To: <17252@nixpkgs.nixlore.dev>
References: <17252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17252#issuecomment-236210838
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think this is _really_ fixed this time.

While I was at it, I removed the Qt 5 dependency from `extra-cmake-modules` so you don't have to maintain any of those patches anymore!
