From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sh: ps: command not found on darwin
Date: Wed, 10 Apr 2019 23:33:54 +0000
Message-ID: <59289.c481910449@nixpkgs.nixlore.dev>
In-Reply-To: <59289@nixpkgs.nixlore.dev>
References: <59289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59289#issuecomment-481910449
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don’t you just need to add darwin.ps to your buildInputs? It’s propagated by cmake if you use the normal stdenv.
