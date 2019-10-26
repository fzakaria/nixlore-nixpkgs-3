From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld crashed on startup
Date: Sat, 26 Oct 2019 18:48:49 +0000
Message-ID: <72030.c546629362@nixpkgs.nixlore.dev>
In-Reply-To: <72030@nixpkgs.nixlore.dev>
References: <72030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72030#issuecomment-546629362
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I believe I fixed the strictDeps issue in https://github.com/NixOS/nixpkgs/commit/64c8f268df0dcda215b0f57a7150d1b87d2af690.

I tried running it on 4c0afa17702c32f40c70482bd16e47b37b30214e without issues, though perhaps if actually used it the crash could be produced.
