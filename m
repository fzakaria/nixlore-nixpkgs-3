From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reliable and trustworthy mirror for Epson artifacts (and maybe others)
Date: Tue, 01 Oct 2019 08:20:16 +0000
Message-ID: <70155.c536925063@nixpkgs.nixlore.dev>
In-Reply-To: <70155@nixpkgs.nixlore.dev>
References: <70155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70155#issuecomment-536925063
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13: it depends on how strong we want the chain of trust to be. Once the artifact disappears from the original source, there is no way to compare it with the original anymore and one has to exclusively rely on the reviewers from back-then. But I also opened this issue to discuss options - the signed source would be more ideal, but I'm fine with just the hashes too, if we consider this trustworthy enough.
