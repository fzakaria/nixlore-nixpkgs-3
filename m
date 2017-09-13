From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Use .dylib not .so on Darwin
Date: Wed, 13 Sep 2017 17:04:15 +0000
Message-ID: <29317.c329233073@nixpkgs.nixlore.dev>
In-Reply-To: <29317@nixpkgs.nixlore.dev>
References: <29317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29317#issuecomment-329233073
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting a disallowed `/nix/store/cjmkwjbyss5a5253d347bshnwmh58vyq-bootstrap-Libsystem/lib` requisite in `stdenv-darwin-boot-2` due to a new additional RPATH entry in libsystem. Hmm...
