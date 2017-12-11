From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Mon, 11 Dec 2017 22:19:30 +0000
Message-ID: <32580.c350877197@nixpkgs.nixlore.dev>
In-Reply-To: <32580@nixpkgs.nixlore.dev>
References: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580#issuecomment-350877197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe [this bug](https://bugs.webkit.org/show_bug.cgi?id=176852)? Could you try running `env WEBKIT_DISABLE_COMPOSITING_MODE=1 epiphany`?
