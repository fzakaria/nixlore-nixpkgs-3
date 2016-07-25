From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Mon, 25 Jul 2016 14:58:27 +0000
Message-ID: <15498.c234978570@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-234978570
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Qt 5.6 version will work with Qt 5.5 applications, but not the other way around.

As far as I can tell, `qt56.fcitx-qt5` doesn't work with `qutebrowser`, `calibre` and probably other applications using `PyQt`.
