From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rosie
Date: Thu, 19 Dec 2019 16:11:42 +0000
Message-ID: <73921.c567554950@nixpkgs.nixlore.dev>
In-Reply-To: <73921@nixpkgs.nixlore.dev>
References: <73921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73921#issuecomment-567554950
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this will require upstream changes too, as it doesn't seem that amenable to packaging as is. It'll take a bit longer than I hoped, I'll see if I have some quiet time over the holiday period to work on it. But we might be able to avoid the linked https://gitlab.com/rosie-pattern-language/rosie/issues/102 as that is about run-time paths, but we know at compile-time where things go.
