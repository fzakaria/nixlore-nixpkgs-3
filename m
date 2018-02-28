From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.exa fails to compile on macOS
Date: Wed, 28 Feb 2018 23:52:02 +0000
Message-ID: <36140.c369424738@nixpkgs.nixlore.dev>
In-Reply-To: <36140@nixpkgs.nixlore.dev>
References: <36140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36140#issuecomment-369424738
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, I just realized the error is different here. Oops. The upstream error is symbol errors with libiconv. The Nix error is `-liconv` itself cannot be found. I didn't realize Nix prevented packages from linking against system-supplied libraries. So pretty much none of my comments about upstream stuff apply here.
