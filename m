From: "dawidsowa" <dawidsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Thu, 09 May 2019 16:40:04 +0000
Message-ID: <61146.c490978232@nixpkgs.nixlore.dev>
In-Reply-To: <61146@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#issuecomment-490978232
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might want something like the following for cbz support:
> 
> ```nix
>   postFixup = ''
>     wrapProgram $out/bin/kcc --prefix PATH : ${ lib.makeBinPath [ p7zip ]}
>   '';
> ```

Sorry if I ask, I'm new to nix, but why would we need these lines?
I've opened archives (with p7zip installed) without adding them.
