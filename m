From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get Nix to be a supported language on travis-ci
Date: Thu, 30 Jun 2016 11:41:25 +0000
Message-ID: <15749.c229634765@nixpkgs.nixlore.dev>
In-Reply-To: <15749@nixpkgs.nixlore.dev>
References: <15749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15749#issuecomment-229634765
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer @domenkozar Even if this would not help nixpkgs PRs, this would help using nixpkgs for building and testing other projects. What are the missing parts from getting this forward? Not being able to use Nix on Travis without sudo makes it currently inconvenient to use Nix in projects outside Nixpkgs (because a duplicate non-Nix build chain must be provided for Travis).
