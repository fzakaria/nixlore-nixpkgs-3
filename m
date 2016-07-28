From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] KDE - systemsettings fails to show "Workspace theme" due to missing QTQuickControls dependency
Date: Thu, 28 Jul 2016 03:19:42 +0000
Message-ID: <17235.c235790110@nixpkgs.nixlore.dev>
In-Reply-To: <17235@nixpkgs.nixlore.dev>
References: <17235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17235#issuecomment-235790110
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When applying the patch in this PR to systemsettings.nix and making an equivalent change in kde-cli-tools.nix, the problem also disappears for me.

@ttuegel, are you sure you're not referring to qtquick1 that has gone away in qt 5.7 and not qtquickcontrols?
http://doc.qt.io/qt-5/qtquickcontrols-overview.html

BTW, apologies for not opening an issue instead of using a halfbaked PR for discussions. That would have been the proper way to do it.
