From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[bisected]_Locale_broken_with_nixpkgs_on_Fedora_{29?= =?utf-8?q?=E2=80=A631}?=
Date: Tue, 14 Jan 2020 09:01:08 +0000
Message-ID: <60414.c574072603@nixpkgs.nixlore.dev>
In-Reply-To: <60414@nixpkgs.nixlore.dev>
References: <60414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60414#issuecomment-574072603
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw I just noticed that weechat suffers from the same issue if built from nixpkgs
on FC31. Same package is fine on nixos. Likewise, the dedicated FC31 package
(which I can’t use directly because FC31 doesn’t ship the Matrix plugin) runs fine
on FC31.
