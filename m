From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 30 Jul 2020 11:36:08 +0000
Message-ID: <84232.c666312957@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-666312957
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW PyQtWebEngine (and PyQt in general) can run fine against a different version of Qt (except when it accidentally doesn't build, like [what you're seeing here](https://www.riverbankcomputing.com/pipermail/pyqt/2020-June/042985.html)). The upstream recommendation is to always use the newest PyQt, even against older Qt versions.

edit: Ah, wait, that's actually the exact issue you're seeing - might want to add that patch then?
