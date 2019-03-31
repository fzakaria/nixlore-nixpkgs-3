From: "JonathanReeve" <JonathanReeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New package: nltk data?
Date: Sun, 31 Mar 2019 16:54:18 +0000
Message-ID: <56094.c478358520@nixpkgs.nixlore.dev>
In-Reply-To: <56094@nixpkgs.nixlore.dev>
References: <56094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56094#issuecomment-478358520
X-GitHub-Login: JonathanReeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just new to writing nix packages, is all. `Nltk.download()` isn't deterministic, so it'd be nice to have Nix download and install `nltk_data`. I imagine it's large-ish, but it can't be too big, since it fits in a Github repo.
