From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build Qt with accessibility support
Date: Mon, 14 Dec 2020 10:24:41 +0000
Message-ID: <39499.c744341960@nixpkgs.nixlore.dev>
In-Reply-To: <39499@nixpkgs.nixlore.dev>
References: <39499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39499#issuecomment-744341960
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`at-spi2-core` should probably enough. ATK is GTK’s accessibility toolkit and I would expect Qt to have an independent implementation of the AT-SPI protocol.
