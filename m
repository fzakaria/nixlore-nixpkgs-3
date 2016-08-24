From: "palinek" <palinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Wed, 24 Aug 2016 07:36:40 +0000
Message-ID: <7525.c241981691@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-241981691
X-GitHub-Login: palinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The inelegant part is that the maximum number of directories is hardcoded (I increased it from 4 to 40), rather than using a dynamic array.

Yep... last night I've ended up in something like this https://github.com/qt/qtbase/compare/dev...palinek:xdg_fallback .... can you have a quick look on it?
