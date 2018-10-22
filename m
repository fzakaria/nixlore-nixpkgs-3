From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom (the game) crashes
Date: Mon, 22 Oct 2018 23:20:36 +0000
Message-ID: <42245.c432025537@nixpkgs.nixlore.dev>
In-Reply-To: <42245@nixpkgs.nixlore.dev>
References: <42245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42245#issuecomment-432025537
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I closed this as resolved after an explanation was given on how to run the game, and I verified that zoom currently works when used as documented.

> A program should not crash when it has no input

I agree that crashing when a required argument is missing is very poor error handling, but that is an upstream issue, not a nixpkgs one. Please report it upstream if you want it improved.
 
> How do other distributions handle this case?

The distros I know of typically limit patching to the minimum necessary to make packages work, and don't try to do upstream's job.
