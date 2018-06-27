From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] haskell generic-builder: Use strictDeps always
Date: Wed, 27 Jun 2018 02:17:02 +0000
Message-ID: <41420.c400520893@nixpkgs.nixlore.dev>
In-Reply-To: <41420@nixpkgs.nixlore.dev>
References: <41420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41420#issuecomment-400520893
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How much breakage are we allowed to have? Packages *should* handle this themselves and they will also get this error in cabal new-build. We are now below 500 failures. Is this okay with everyone or should we keep fixing more?
