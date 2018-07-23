From: "jhenahan" <jhenahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackagesNg.overrideScope throws error: attribute 'fixed-points' missing
Date: Mon, 23 Jul 2018 20:10:04 +0000
Message-ID: <43398.c407184933@nixpkgs.nixlore.dev>
In-Reply-To: <43398@nixpkgs.nixlore.dev>
References: <43398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43398#issuecomment-407184933
X-GitHub-Login: jhenahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hit this as well. Looks like https://github.com/NixOS/nixpkgs/commit/4794aa5de233b5bf2d1c3245946379699d023467 fixes it.
