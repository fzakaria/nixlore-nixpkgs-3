From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package postfix contains broken symlinks
Date: Sun, 28 Feb 2016 06:37:50 +0000
Message-ID: <12017.c189797802@nixpkgs.nixlore.dev>
In-Reply-To: <12017@nixpkgs.nixlore.dev>
References: <12017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12017#issuecomment-189797802
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Postfix seems to do something weird. As you can see in https://github.com/NixOS/nixpkgs/blob/7ec9ce56f4f0aecab0210a4ba7d3af054c0eb8ed/pkgs/servers/mail/postfix/3.0.nix#L48, it's putting the the full path of `$out` under `installdir`. I guess that was the reason 3.0.nix was written like that. Need to dig more.
