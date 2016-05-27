From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild always downloads nix expressions when doing --upgrade
Date: Fri, 27 May 2016 14:34:12 +0000
Message-ID: <15755.c222162397@nixpkgs.nixlore.dev>
In-Reply-To: <15755@nixpkgs.nixlore.dev>
References: <15755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15755#issuecomment-222162397
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package may be updated even if its version does not change; for example if any of its inputs change. This is expected (and desired) behavior.
