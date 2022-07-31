From: "iavael" <iavael@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Sun, 31 Jul 2022 10:57:24 +0000
Message-ID: <30336.c1200400345@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1200400345
X-GitHub-Login: iavael
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@io12
2. Flatpak has PATH at ${installation_base}/export/bin per installation.
Also remember that there may be multiple installations (default for "system" is /var/lib/flatpak and for "user" is $XDG_DATA_DIR/flatpak), which are defined at /etc/flatpak/installations.d (https://docs.flatpak.org/en/latest/tips-and-tricks.html)
