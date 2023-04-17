From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtWebKit needs to be deprecated
Date: Mon, 17 Apr 2023 13:18:56 +0000
Message-ID: <53079.c1511333234@nixpkgs.nixlore.dev>
In-Reply-To: <53079@nixpkgs.nixlore.dev>
References: <53079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53079#issuecomment-1511333234
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`quiterss` seems to be unmaintained (see https://github.com/QuiteRSS/quiterss/issues/1566) so the issue dealing with the removal of QtWebKit (https://github.com/QuiteRSS/quiterss/issues/1573) will probably never be resolved.

The suggested move to QuiteRSS2 (https://github.com/QuiteRSS/quiterss2) might make sense, since it uses QtWebEngine, but I'm unsure about any unwanted implications this could lead to.
Also, it too hasn't had commits since May 2020 and there is no stable release.
