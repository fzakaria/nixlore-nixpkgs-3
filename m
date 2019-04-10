From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: respect NIX_SSL_CERT_FILE, remove 3.5.10 on darwin
Date: Wed, 10 Apr 2019 07:00:09 +0000
Message-ID: <58611.c481560485@nixpkgs.nixlore.dev>
In-Reply-To: <58611@nixpkgs.nixlore.dev>
References: <58611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58611#issuecomment-481560485
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's my point, `add_system_trust` is probably not used anywhere. And if it is it's probably not an important feature that will fail.
