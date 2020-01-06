From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 06 Jan 2020 15:02:40 +0000
Message-ID: <76653.c571171238@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-571171238
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what else needs to be done?

Aside from the option to not build `Everything.agda` and somehow regain some caching (which could both be done later if they are difficult), then the only thing I can think of is documentation. Then I'd be happy for this to be merged.

> do not work when there is a `src` folder

I think `src/` should be discovered from the `.agda-lib` file. This is how Agda understands what is referred to in `Everything.agda`, as far as I know.
