From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Wed, 19 Dec 2018 01:03:21 +0000
Message-ID: <52403.c448430610@nixpkgs.nixlore.dev>
In-Reply-To: <52403@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#issuecomment-448430610
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo Btw, `buildGoPackage` and `stdenv.mkDerviation` both default `name` from pname and version.

Might be something you want to drop later.
