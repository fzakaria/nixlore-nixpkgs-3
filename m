From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard layout defaults to QWERTY in display managers
Date: Sun, 08 Apr 2018 18:48:55 +0000
Message-ID: <38481.c379572855@nixpkgs.nixlore.dev>
In-Reply-To: <38481@nixpkgs.nixlore.dev>
References: <38481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38481#issuecomment-379572855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cx405 Oh, right sorry. There is `$out/share/sddm/translations/ru.qm` so that should work. I have no idea how QT searches for translations, perhaps sddm needs to be wrapped with `--prefix XDG_DATA_DIRS : "$out/share"`.
