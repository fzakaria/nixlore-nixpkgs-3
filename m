From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rss2email: globally install rss2email
Date: Wed, 15 Apr 2020 23:40:56 +0000
Message-ID: <85316.c614332920@nixpkgs.nixlore.dev>
In-Reply-To: <85316@nixpkgs.nixlore.dev>
References: <85316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85316#issuecomment-614332920
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, what I mean is doing `r2e run` won't actually run `rss2email`, because it'd operate as a different user -- so the `r2e` in `$PATH` would have no way to interoperate with the `services.rss2email` module -- contrarily to what I usually see with modules that make available something in `systemPackages`
