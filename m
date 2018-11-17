From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add preferLocalBuild=true; on derivations for config files and closureInfo
Date: Sat, 17 Nov 2018 21:48:34 +0000
Message-ID: <50504.c439650027@nixpkgs.nixlore.dev>
In-Reply-To: <50504@nixpkgs.nixlore.dev>
References: <50504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50504#issuecomment-439650027
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay to me. Not to bikeshed here but I wonder if runCommand should just always do preferLocalBuild? Those are rarely big enough for it to be worthwhile to do remotely.
