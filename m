From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pulseeffects broken
Date: Sat, 02 Mar 2019 17:02:09 +0000
Message-ID: <56712.c468938735@nixpkgs.nixlore.dev>
In-Reply-To: <56712@nixpkgs.nixlore.dev>
References: <56712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56712#issuecomment-468938735
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `pyqt4` needs `qt4` in nativeBuildInputs for qmake. `lndir` also needs to go in nativeBuildInputs.
