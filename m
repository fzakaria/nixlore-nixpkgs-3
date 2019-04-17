From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-derivation: put patches in all derivations
Date: Wed, 17 Apr 2019 20:01:36 +0000
Message-ID: <59755.c484239468@nixpkgs.nixlore.dev>
In-Reply-To: <59755@nixpkgs.nixlore.dev>
References: <59755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59755#issuecomment-484239468
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes! I would like to do this for all standard variables. It is good preparation for structured attrs too.

@matthewbauer could you also go in `setup.hs` and simplify the variable references, since `set -u` will no longer get in the way?
