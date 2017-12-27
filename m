From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config not founding dbus-1
Date: Wed, 27 Dec 2017 02:00:48 +0000
Message-ID: <33096.c354036903@nixpkgs.nixlore.dev>
In-Reply-To: <33096@nixpkgs.nixlore.dev>
References: <33096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33096#issuecomment-354036903
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p cargo dbus pkgconfig --pure --run 'cargo build --release'` works for me.
