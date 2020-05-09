From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Sat, 09 May 2020 13:34:28 +0000
Message-ID: <84232.c626177153@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-626177153
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! Once again I find myself celebrating a failure :D

quasselcore from nixos-unstable fails to find the database plugins with Qt5.12 once I removed the patch in question from Qt's derivation! strace looks very similar too!

5/8 components built for quassel+Qt5.14, having updated the patch to work in 5.14. Let's see how that goes
