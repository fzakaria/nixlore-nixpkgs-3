From: "OkIdeal0" <OkIdeal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: crash on some instructions involving openblas
Date: Sat, 10 Mar 2018 03:35:26 +0000
Message-ID: <36235.c371999401@nixpkgs.nixlore.dev>
In-Reply-To: <36235@nixpkgs.nixlore.dev>
References: <36235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36235#issuecomment-371999401
X-GitHub-Login: OkIdeal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late answer. The binaries from the master branch seem to work. The initial crashes are gone and running `sage -t ` gives only unrelated failures. Installing from `https://nixos.org/channels/nixpkgs-unstable` still gives me the old, faulty binaries though.
