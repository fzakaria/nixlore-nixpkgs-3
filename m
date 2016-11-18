From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nocrypto: 0.5.1 -> 0.5.3
Date: Fri, 18 Nov 2016 08:00:15 +0000
Message-ID: <20505.c261470971@nixpkgs.nixlore.dev>
In-Reply-To: <20505@nixpkgs.nixlore.dev>
References: <20505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20505#issuecomment-261470971
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `ocamlPackages.nocrypto` is broken (no longer evaluates).

`nox-review` does not attempt to build things that do not evaluate.
