From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kio: patch for Qt 5.9.3
Date: Sat, 02 Dec 2017 19:22:56 +0000
Message-ID: <32253.c348713843@nixpkgs.nixlore.dev>
In-Reply-To: <32253@nixpkgs.nixlore.dev>
References: <32253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32253#issuecomment-348713843
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These patches were specifically recommended by KDE upstream

What do you mean? Where are they recommended?

> now we are two bugfix releases behind on Qt.

Looking at the list of [bugs fixed in Qt 5.9.3](https://bugreports.qt.io/issues/?filter=19007), a lot of them were introduced in Qt 5.9.2, so we are more like one bugmake and one bugfix release behind :) But if you think that we should upgrade before KDE prepares a release that supports the new Qt, we can begin by merging this PR.
