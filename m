From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Wed, 28 Nov 2018 16:46:36 +0000
Message-ID: <38698.c442517921@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-442517921
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is a good example why we encourage contributions to be split up into small pieces.

nixpkgs moves *very* fast and PRs that hang around half a year, accumulating changes across 50+ files are too big pain to review and merge in timely manner (given that we work async).

It's a shame, I love the work that @thoughtpolice did. Maybe time to start breaking it up?
