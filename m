From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split up pkgs/development/libraries
Date: Sat, 21 Apr 2018 02:29:52 +0000
Message-ID: <39169.c383260769@nixpkgs.nixlore.dev>
In-Reply-To: <39169@nixpkgs.nixlore.dev>
References: <39169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39169#issuecomment-383260769
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I was typing less p/d/l/colord and then pressing tab key like crazy but the library just was not where I would expect it.

Yeah I think this is definitely an issue. My solution is to just use ```EDITOR=echo nix edit -f. colord``` if you need the path.
