From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: add isELFExec, isELFDyn, fix wrappers
Date: Fri, 16 Aug 2019 23:43:01 +0000
Message-ID: <66725.c522182467@nixpkgs.nixlore.dev>
In-Reply-To: <66725@nixpkgs.nixlore.dev>
References: <66725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66725#issuecomment-522182467
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I could get rid of all the `dontWrapGApps` instances I introduced by extending the setup hook with a way to filter the matched files with something like `gappsMatchFiles`.
