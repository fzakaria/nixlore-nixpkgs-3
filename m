From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Thu, 26 Mar 2020 08:03:27 +0000
Message-ID: <51025.c604286030@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-604286030
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ravi9562 it looks like you are using Cygwin and not Nix. Nix (not "*nix", not UNIX) is an alternative package manager that is not available in the Cygwin package list. Unless you have consciously decided to use the Nix package manager (in which case I apologize for the lengthy answer), you should probably contact Cygwin people if this persists. That said, you'll have to replace the symlink or create the file that it points to. If you need help with the basics of UNIX commands, this is not the right place to ask; ask on stackoverflow.com instead.
