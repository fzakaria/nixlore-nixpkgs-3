From: "davidism" <davidism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flask patch reversion causing breakage in development mode
Date: Tue, 29 Dec 2020 20:43:37 +0000
Message-ID: <72345.c752235107@nixpkgs.nixlore.dev>
In-Reply-To: <72345@nixpkgs.nixlore.dev>
References: <72345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72345#issuecomment-752235107
X-GitHub-Login: davidism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably that's in the context of "developing a system package to be installed with Nix", which would be using Flask as a dependency, not as the `flask` CLI and development server.
