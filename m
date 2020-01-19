From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unknown group plugdev" errors from pkgs.libu2f-host
Date: Sun, 19 Jan 2020 16:35:14 +0000
Message-ID: <76482.c576022238@nixpkgs.nixlore.dev>
In-Reply-To: <76482@nixpkgs.nixlore.dev>
References: <76482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76482#issuecomment-576022238
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timstott If I'm not mistaken, this comment is not about nixpkgs on non-systemd distros, but other non-systemd distros in general.

As written in https://github.com/Yubico/libu2f-host/issues/116#issuecomment-576022128, we probably can just ignore the warning for now, and remove the udev rule entirely once a systemd with https://github.com/systemd/systemd/commit/d45ee2f31a8358db0accde2e7c81777cedadc3c2 has landed in nixpkgs.
