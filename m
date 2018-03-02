From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Fri, 02 Mar 2018 20:26:38 +0000
Message-ID: <36226.c370042763@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370042763
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c one can do arbitrary predicate for `meta.broken` instead of `assert`, right?

I view the overall `nix-env` policy as working around broken nix code in nixpkgs, rather than known-broken packages. We should fail fast except for at the outer level.
