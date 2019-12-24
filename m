From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoqt: use qt5's mkDerivation
Date: Tue, 24 Dec 2019 19:59:20 +0000
Message-ID: <76433.r336266544@nixpkgs.nixlore.dev>
In-Reply-To: <76433@nixpkgs.nixlore.dev>
References: <76433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76433#pullrequestreview-336266544
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you use `mkDerivation` instead of `stdenv.mkDerivation`?
This is actually the qt specific deriver which automatically adds `wrapQtAppsHook`.
