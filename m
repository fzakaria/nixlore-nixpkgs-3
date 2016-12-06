From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: set CURL_CA_BUNDLE
Date: Tue, 06 Dec 2016 10:17:20 +0000
Message-ID: <20924.c265112441@nixpkgs.nixlore.dev>
In-Reply-To: <20924@nixpkgs.nixlore.dev>
References: <20924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20924#issuecomment-265112441
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be that some build process of a crate you're using depends on `CURL_CA_BUNDLE`. If so, I suggest you set it locally for your project (either via `shell.nix`, `default.nix`, direnv, or some other mechanism)
