From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Tue, 06 Nov 2018 01:22:12 +0000
Message-ID: <49595.c436097322@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-436097322
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a good idea but it seems a little weird putting something so go-specific in fetchFromGitHub. Could we instead call it something like "shortUrl" (or better yet just "url" if go supports the https:// prefix).

I kinda agree? Maybe do both, so that you can still do `inherit (goPackagePath)`
