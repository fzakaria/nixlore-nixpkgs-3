From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5/qtbase-setup-hook.sh: attempt to make directories only if needed
Date: Sat, 23 Sep 2017 11:40:23 +0000
Message-ID: <29665.c331628487@nixpkgs.nixlore.dev>
In-Reply-To: <29665@nixpkgs.nixlore.dev>
References: <29665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29665#issuecomment-331628487
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to work for me. Have you tried for wireshark specifically or ?
Like I get:
`cp: impossible de créer le fichier standard '/home/teto/wireshark/__nix_qt5__/bin/qmake'` (can't create the file because it already exists)
