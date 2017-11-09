From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release quality 17.09
Date: Thu, 09 Nov 2017 19:27:43 +0000
Message-ID: <31045.c343264647@nixpkgs.nixlore.dev>
In-Reply-To: <31045@nixpkgs.nixlore.dev>
References: <31045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31045#issuecomment-343264647
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Unfree packages**: I don't see it as being that much about legal reasons but about current policy for the build farm &ndash; it disallows building "unfree" packages and now it's explicitly written down in docs.  Note that many distributions don't even allow them into the main repository.  I'm personally not too motivated by them, but if enough people are interested, surely they can put together a Hydra instance doing the additional unfree tests (and write them first, actually :).

**Negativity**: I'm personally not at all against criticizing etc. but it seems only useful if it's done in a "productive way", i.e. focused on fixing those problems.  For example, you claimed that idempotency got broken but you provided almost no information about it (so far).
