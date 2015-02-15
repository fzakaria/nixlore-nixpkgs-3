From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add microscheme
Date: Sun, 15 Feb 2015 20:42:09 +0000
Message-ID: <6342.c74435824@nixpkgs.nixlore.dev>
In-Reply-To: <6342@nixpkgs.nixlore.dev>
References: <6342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6342#issuecomment-74435824
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (As a side note, do you have some hints as to why differentiates behavior between
> compiled and interpreted languages?)

No, sorry. I don't know how it's implemented.

> I believe we need to keep the propagatedBuildInputs though:

No, it's not needed. Once the wrapProgram is correct, you will see avr-gcc and avrdude correctly listed as runtime dependencies with "nix-store -qR ./result" command.
