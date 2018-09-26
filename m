From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 26 Sep 2018 01:13:46 +0000
Message-ID: <47182.c424551876@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-424551876
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a separate PR to start taking a look at `unfreeRedistributable` and some potential license refactorings, but in the meantime I don't think it's much of a problem if Hydra does not build and distribute this.  After all, the only thing the "build" is doing is transmuting one binary package into another.
