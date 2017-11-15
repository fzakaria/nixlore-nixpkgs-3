From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrapping environment variables in GNOME 3 applications
Date: Wed, 15 Nov 2017 10:03:39 +0000
Message-ID: <14120.c344544548@nixpkgs.nixlore.dev>
In-Reply-To: <14120@nixpkgs.nixlore.dev>
References: <14120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14120#issuecomment-344544548
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the core GNOME, I only came across two not wrapped executables. `gsettings` from `glib` package and `at-spi-bus-launcher` from `at-spi2-core`. Unfortunately the former cannot be wrapped due to `dconf` depending on `glib`.
