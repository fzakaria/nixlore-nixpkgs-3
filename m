From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 08:38:20 +0000
Message-ID: <88023.c630033675@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630033675
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I vote for option `a)` `pname = "foo-unstable"; version = "YYYY-MM-DD";` to be consistent with `parseDrvName`

Beeing consistent with nix builtins also means that tools/services that evaluate nix will show versions the same way the user sees it in the code, i.e.  https://repology.org, nixpkgs-review or https://lazamar.co.uk/nix-versions/
