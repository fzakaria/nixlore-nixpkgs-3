From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Sun, 18 Nov 2018 02:54:34 +0000
Message-ID: <49206.c439663665@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-439663665
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought that the above (step 3) would only happen after installing many Haskell packages, but I was incorrect.  The above still happens when trying to install `termonad` even *without* having done steps 1 and 2 first.  

It appears the the error from step 3 will happen if all you do is just try to build `termonad` with `stack`.
