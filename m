From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Clamsmtp package and module
Date: Sun, 31 Dec 2017 16:35:11 +0000
Message-ID: <33230.c354613192@nixpkgs.nixlore.dev>
In-Reply-To: <33230@nixpkgs.nixlore.dev>
References: <33230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33230#issuecomment-354613192
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, doesn't work any better with an additional `PrivateTmp` as per last push -f :/ (also, I can't just add in `PrivateNetwork`, as clamsmtp is indeed supposed to listen on a port on localhost)
