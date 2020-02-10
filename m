From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave packages documentation missing
Date: Mon, 10 Feb 2020 12:56:16 +0000
Message-ID: <65398.c584109165@nixpkgs.nixlore.dev>
In-Reply-To: <65398@nixpkgs.nixlore.dev>
References: <65398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65398#issuecomment-584109165
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's certainly a nice idea. The popular octave package `symbols` for example requires some python libraries and they aren't loaded if octave doesn't have the correct `PYTHONPATH` in it's environment.
