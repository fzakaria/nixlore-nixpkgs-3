From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 1.6.2 -> 1.6.3
Date: Tue, 31 Mar 2020 00:14:59 +0000
Message-ID: <83781.c606319731@nixpkgs.nixlore.dev>
In-Reply-To: <83781@nixpkgs.nixlore.dev>
References: <83781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83781#issuecomment-606319731
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully ran the installed tests locally using `nix run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A flatpak.installedTests --no-out-link)/share`.
