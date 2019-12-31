From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtwebengine is broken on macOS
Date: Tue, 31 Dec 2019 00:14:29 +0000
Message-ID: <76715.c569833501@nixpkgs.nixlore.dev>
In-Reply-To: <76715@nixpkgs.nixlore.dev>
References: <76715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76715#issuecomment-569833501
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a dependency of `anki`.

*edit*: sorry, I see what you mean now. `qtwebengine` is a dependency of `anki`. I was confused by the message from the build saying that QT would be installed in `/nix/store/...qtbase`.
