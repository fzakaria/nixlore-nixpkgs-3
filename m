From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonMinimal: don't include site-customise
Date: Thu, 12 Mar 2020 16:38:43 +0000
Message-ID: <82405.c598289075@nixpkgs.nixlore.dev>
In-Reply-To: <82405@nixpkgs.nixlore.dev>
References: <82405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82405#issuecomment-598289075
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recall @LnL7 mentioning something about copying over/vendoring a `bootstrappingPython`, so the `python.buildEnv` changes don't affect the glibc build.
