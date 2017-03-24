From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is failing
Date: Fri, 24 Mar 2017 08:40:38 +0000
Message-ID: <24245.c288963947@nixpkgs.nixlore.dev>
In-Reply-To: <24245@nixpkgs.nixlore.dev>
References: <24245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24245#issuecomment-288963947
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaik it happens if you pass a string instead of a path to `builtins.filterSource`, but here it appears to be a path returned by `fetchFromGitHub`? Confusing.
