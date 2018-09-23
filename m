From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dyld: Symbol not found: ___CFObjCIsCollectable
Date: Sun, 23 Sep 2018 02:57:31 +0000
Message-ID: <45042.c423788070@nixpkgs.nixlore.dev>
In-Reply-To: <45042@nixpkgs.nixlore.dev>
References: <45042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45042#issuecomment-423788070
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a suggestion at https://github.com/NixOS/nixpkgs/blob/7736337916538aab67a00739c53b8434da773a3b/doc/functions.xml#L636 about this specific error message, I'm attempting a GHC build with `cacert` added to `nativeBuildInputs` to see if that gets things any further along. Will update if/when it finishes.

Update: No dice. Same `___CFObjCIsCollectable`, same error about unknown CA.
