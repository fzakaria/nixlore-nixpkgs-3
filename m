From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termite sets unknown TERM variable
Date: Sun, 03 Apr 2016 12:56:51 +0000
Message-ID: <8473.c204969538@nixpkgs.nixlore.dev>
In-Reply-To: <8473@nixpkgs.nixlore.dev>
References: <8473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8473#issuecomment-204969538
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS the `TERMINFO_DIRS` is set properly. Can you confirm that this is still an issue in other Linuxes ?

On remote NixOS servers I also add `termite.terminfo` to the `environment.systemPackages` but sshing into debian boxes is always a pain because of the missing terminfo
