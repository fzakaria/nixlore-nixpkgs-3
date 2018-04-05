From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cursor is too tiny on HiDPI displays
Date: Thu, 05 Apr 2018 23:18:13 +0000
Message-ID: <34603.c379104493@nixpkgs.nixlore.dev>
In-Reply-To: <34603@nixpkgs.nixlore.dev>
References: <34603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34603#issuecomment-379104493
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW upgrading to NixOS 18.03 *and* enabling `desktopManager.plasma5` (you don't have to use KDE) somehow resolved this issue for me. No problems on a 5k 27" display.
