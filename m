From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnugrep: fix cross-compilation (buildInputs -> nativeBuildInputs)
Date: Sat, 20 Jun 2015 13:49:11 +0000
Message-ID: <8433.c113770155@nixpkgs.nixlore.dev>
In-Reply-To: <8433@nixpkgs.nixlore.dev>
References: <8433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8433#issuecomment-113770155
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg: Thanks for the info.

Btw, this confuses me, https://github.com/dezgeg/nixpkgs/commit/6d0f474ca30539ba85ccb4ac70b9512f6b1c7eea

because we have buildInputs, nativeBuildInputs AND derivation + derivation.crossDrv. So when specifying what kind of a dependency something is (host or target), there is seemingly multiple ways to do it.
