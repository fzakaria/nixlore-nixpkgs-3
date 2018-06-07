From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.4.2 -> 0.4.3
Date: Thu, 07 Jun 2018 22:14:07 +0000
Message-ID: <41636.c395582556@nixpkgs.nixlore.dev>
In-Reply-To: <41636@nixpkgs.nixlore.dev>
References: <41636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41636#issuecomment-395582556
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm… looks like an error unrelated to `nheko` on `x86_64-linux` (one dependency of `mesa-noglu` couldn't be built).

Let's try again.
@GrahamcOfBorg build nheko
