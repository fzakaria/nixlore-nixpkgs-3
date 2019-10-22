From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Remove unused extraFlagsArray feature
Date: Tue, 22 Oct 2019 17:50:29 +0000
Message-ID: <69370.c545078238@nixpkgs.nixlore.dev>
In-Reply-To: <69370@nixpkgs.nixlore.dev>
References: <69370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69370#issuecomment-545078238
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm [mostly things like this](https://github.com/arcnmx/nixexprs-rust/commit/9a630deb8192472ad08bde6388fbdbfa1a257d77) and `set` does work fine. To be fair using `run` like that is probably an indicator that it's worth using an actual/custom wrapper anyway.
