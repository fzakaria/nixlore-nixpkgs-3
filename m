From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add trusted computing components
Date: Sun, 06 Apr 2014 20:54:19 +0000
Message-ID: <2129.c39680373@nixpkgs.nixlore.dev>
In-Reply-To: <2129@nixpkgs.nixlore.dev>
References: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129#issuecomment-39680373
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have the `requireFile` function for this use case. See `pkgs/build-support/trivial-builders.nix` for the definition and `oraclejdk7` for an example use.
