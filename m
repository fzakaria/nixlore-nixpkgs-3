From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Thu, 09 Jan 2020 17:01:53 +0000
Message-ID: <76861.c572656655@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-572656655
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth this also adds an exception, when order of items in `either` matters. ADT with exceptions :)

I can't build of top of my head a counterexample (when `either` is "ADT with exceptions" with current types), maybe it is flawed already. In that case, adding another "exception" is fine.
