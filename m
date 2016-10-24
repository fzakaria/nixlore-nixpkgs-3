From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: darwin fix
Date: Mon, 24 Oct 2016 19:57:21 +0000
Message-ID: <19816.c255847920@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816#issuecomment-255847920
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I meant was something more like the julia definition. Since this aspect of octave seems to only be a problem on darwin, we could say openblas = if stdenv.isDarwin openblasCompat else openblas; when calling the octave function from all-packages.

This is generally the preferred way.
