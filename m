From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ibus: binding fixes
Date: Sat, 01 Jun 2019 20:34:15 +0000
Message-ID: <62392.c497975656@nixpkgs.nixlore.dev>
In-Reply-To: <62392@nixpkgs.nixlore.dev>
References: <62392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62392#issuecomment-497975656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I feel stupid. We actually need to use `(p.toPythonModule ibus)` for Python’s `buildEnv` to consider the package.
