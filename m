From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hyperdex: could not exec replicant
Date: Fri, 02 Sep 2016 21:37:27 +0000
Message-ID: <17995.c244493358@nixpkgs.nixlore.dev>
In-Reply-To: <17995@nixpkgs.nixlore.dev>
References: <17995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17995#issuecomment-244493358
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just testing, not relying on it. Removal sounds okay to me.

Alternately, I tested and adding `replicant` to `propagatedUserEnvPkgs` (in addition to `buildInputs`) fixes the problem.
