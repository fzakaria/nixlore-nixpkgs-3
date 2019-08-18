From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: use wrapQtAppsHook to fix execution
Date: Sun, 18 Aug 2019 17:46:20 +0000
Message-ID: <66796.c522341342@nixpkgs.nixlore.dev>
In-Reply-To: <66796@nixpkgs.nixlore.dev>
References: <66796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66796#issuecomment-522341342
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace

These are good suggestions, applied both. Thanks!

@symphorien

> I think "keeping the version of qt in qtwebengine and anki" is the job of libsForQt5.callPackage.

Normally, yes, but it is `pyqtwebengine`, not `qtwebengine`, i.e. it is a package from `pythonPackages`, not from `qtPackages`.
