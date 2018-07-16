From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson: cc.find_library doesn't work
Date: Mon, 16 Jul 2018 10:52:55 +0000
Message-ID: <39547.c405211187@nixpkgs.nixlore.dev>
In-Reply-To: <39547@nixpkgs.nixlore.dev>
References: <39547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39547#issuecomment-405211187
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just might have been wrong library names: https://gitlab.gnome.org/GNOME/tracker-miners/commit/02497b42bab5ff4f2f5a9c956cec0057a2adc7e5 `tracker-miners` 2.0.5 build without manually setting `LIBRARY_PATH`.
