From: "lrworth" <lrworth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt-full-5.11.1 on macOS incorrectly depends on bluez
Date: Mon, 17 Dec 2018 12:52:53 +0000
Message-ID: <52434.c447835601@nixpkgs.nixlore.dev>
In-Reply-To: <52434@nixpkgs.nixlore.dev>
References: <52434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52434#issuecomment-447835601
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing this dependency manually leaves a number of other issues, e.g. qtwebengine doesn't compile, so this may be nontrivial.
