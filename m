From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename: addition
Date: Thu, 08 Feb 2018 20:31:56 +0000
Message-ID: <34719.c364239212@nixpkgs.nixlore.dev>
In-Reply-To: <34719@nixpkgs.nixlore.dev>
References: <34719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34719#issuecomment-364239212
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a utility that just happens to be implemented in Perl so I think it is better put in, e.g., `pkgs/tools/misc/rename/default.nix` like any other package. You can have a look at `./pkgs/tools/typesetting/biber/default.nix` for an example of a "standalone Perl package".
