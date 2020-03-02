From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook: Fix #78803
Date: Mon, 02 Mar 2020 23:59:45 +0000
Message-ID: <81475.c593688532@nixpkgs.nixlore.dev>
In-Reply-To: <81475@nixpkgs.nixlore.dev>
References: <81475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81475#issuecomment-593688532
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, using `preFixupPhases` looks fine to me for #78803 within the limitations of the current builder.

Not sure why are you removing the prefix check, though.
