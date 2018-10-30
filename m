From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Tue, 30 Oct 2018 15:06:55 +0000
Message-ID: <20649.c434338505@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-434338505
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbenst: well in theory there's __init__() and __precompile__(false) for packages where precompilation cannot happen. See https://docs.julialang.org/en/v1/manual/modules/index.html#Module-initialization-and-precompilation-1

About the non-determinism: that seems to be a problem they need to solve, not one we need to workaround
