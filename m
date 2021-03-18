From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scribusUnstable: PDF import fails
Date: Thu, 18 Mar 2021 11:29:08 +0000
Message-ID: <71154.c801845226@nixpkgs.nixlore.dev>
In-Reply-To: <71154@nixpkgs.nixlore.dev>
References: <71154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71154#issuecomment-801845226
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with `nix-shell --pure -p scribusUnstable` in scribus 1.5.6, and it is fixed when using `nix-shell --pure -p scribusUnstable ghostscript`.

What's strange is that I can _import_ PDFs in scribus 1.5.6, I was assuming this calls ghostscript as well?
