From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] finalterm: New package
Date: Sun, 13 Jul 2014 23:47:49 +0000
Message-ID: <3263.c48855412@nixpkgs.nixlore.dev>
In-Reply-To: <3263@nixpkgs.nixlore.dev>
References: <3263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3263#issuecomment-48855412
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the path to bash, should I use

``` nix
"/run/current-system/sw/bin/bash"
```

or

``` nix
"${bashInteractive}/bin/bash"
```

?

**Edit:** I think this is fine as it is (using `"${bashInteractive}/bin/bash"`); otherwise this wouldn't work on non-NixOS systems.
