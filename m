From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-icon-resource install: cannot touch '/homeless-shelter/.local/share/icons/hicolor/.xdg-icon-resource-dummy'
Date: Sun, 02 Jun 2019 11:59:58 +0000
Message-ID: <62495.c498024646@nixpkgs.nixlore.dev>
In-Reply-To: <62495@nixpkgs.nixlore.dev>
References: <62495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62495#issuecomment-498024646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can also use `DESTDIR=/.` or not provide xdg tools to use the chroot branch: https://github.com/phoronix-test-suite/phoronix-test-suite/blob/8ef44f39baf65e7473ce4670189ff64cd09113e9/install-sh#L102
