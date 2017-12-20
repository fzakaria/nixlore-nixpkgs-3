From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Orca: init 3.26.0
Date: Wed, 20 Dec 2017 03:38:31 +0000
Message-ID: <32866.c352956140@nixpkgs.nixlore.dev>
In-Reply-To: <32866@nixpkgs.nixlore.dev>
References: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866#issuecomment-352956140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TypeError: Argument 1 does not allow None as a value

Reading [this](https://discourse.mopidy.com/t/scanner-fails-on-debian/1954/13), I somehow managed to guess we are missing `gst_all_1.gst-plugins-good`.
