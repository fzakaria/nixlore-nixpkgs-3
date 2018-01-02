From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ts3client is missing a library?
Date: Tue, 02 Jan 2018 17:20:16 +0000
Message-ID: <33274.c354820351@nixpkgs.nixlore.dev>
In-Reply-To: <33274@nixpkgs.nixlore.dev>
References: <33274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33274#issuecomment-354820351
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, building with `libsForQt59` instead of `libsForQt56` makes it work again. This should be fixed in nixpkgs, right? That may mean that a dependency was not caught and qt is relying on what it finds in the environment.
