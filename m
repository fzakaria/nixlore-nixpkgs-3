From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson could be bumped from 0.44.0 to 0.46.0
Date: Tue, 15 May 2018 12:25:31 +0000
Message-ID: <40422.c389147805@nixpkgs.nixlore.dev>
In-Reply-To: <40422@nixpkgs.nixlore.dev>
References: <40422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40422#issuecomment-389147805
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have meson 0.45.1 in `nixos-unstable`.

Feel free to open a pull request with 0.46.0. Usually, trying to build just a few dependent packages (e.g. `systemd`, `json-glib`, `colord`, `appstream-glib`) should be enough.
