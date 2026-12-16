From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apache-orc: enable strictDeps, structuredAttrs, clean up, add cmakeConfigModules
Date: Wed, 16 Dec 2026 20:40:43 +0000
Message-ID: <603380.r6379983592@nixpkgs.nixlore.dev>
In-Reply-To: <603380@nixpkgs.nixlore.dev>
References: <603380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603380#pullrequestreview-6379983592
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered instead patching .cmake files in this package to remove `NO_DEFAULT_PATH` from `find_path(` so that these can be set up the conventional way instead of being force-overridden?
