From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireshark 2.4.4 build broken
Date: Mon, 29 Jan 2018 19:53:06 +0000
Message-ID: <34003.c361365710@nixpkgs.nixlore.dev>
In-Reply-To: <34003@nixpkgs.nixlore.dev>
References: <34003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34003#issuecomment-361365710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aKriJcz QT is not needed, the issue was that both QT and GTK frontends would be built unless the QT one was explicitly disabled.
