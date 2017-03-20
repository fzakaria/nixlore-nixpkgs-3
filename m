From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to build with clang 4.0?
Date: Mon, 20 Mar 2017 12:36:49 +0000
Message-ID: <24115.c287746879@nixpkgs.nixlore.dev>
In-Reply-To: <24115@nixpkgs.nixlore.dev>
References: <24115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24115#issuecomment-287746879
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego awesome :) Are you happy with the solution for clang? You could also assert in Nix code for `clang.version` to start with `4`.
