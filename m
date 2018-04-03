From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell-extensions-3.28 are broken on unstable
Date: Tue, 03 Apr 2018 12:35:18 +0000
Message-ID: <38377.c378234108@nixpkgs.nixlore.dev>
In-Reply-To: <38377@nixpkgs.nixlore.dev>
References: <38377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38377#issuecomment-378234108
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can enable it but the theme switching does not work. I seems to require the extension schemas in `XDG_DATA_DIRS` when running Tweaks. Maybe it got picked up from global `XDG_DATA_DIRS` for bash users, but the option was always disabled for me with fish.
