From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] geogebra: init at 5.0.264.0
Date: Sun, 31 Jul 2016 20:47:33 +0000
Message-ID: <17400.c236455624@nixpkgs.nixlore.dev>
In-Reply-To: <17400@nixpkgs.nixlore.dev>
References: <17400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17400#issuecomment-236455624
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR @moyamo. You've defined a custom builder to specify the installPhase, however, you can do this is directly in `stdenv.mkDerivation { }`.
