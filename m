From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qscintilla: enable for python3
Date: Tue, 29 Jan 2019 10:23:54 +0000
Message-ID: <54834.c458487122@nixpkgs.nixlore.dev>
In-Reply-To: <54834@nixpkgs.nixlore.dev>
References: <54834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54834#issuecomment-458487122
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I used this approach (python2+pyqt4 / python3+pyqt5) to minimize the impact on existing derivations. I did not check yet what would be the impact of migrating the python2 binding to qt5 inside nixpkgs, but it will be a breaking change for people relying on it outside of nixpkgs.

I’ll have a look ASAP at it and let you know what are the impacts within nixpkgs.
