From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Port Nix Pills in to a document produced by Nixpkgs
Date: Sun, 13 Aug 2017 12:13:16 +0000
Message-ID: <27908.c322038462@nixpkgs.nixlore.dev>
In-Reply-To: <27908@nixpkgs.nixlore.dev>
References: <27908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27908#issuecomment-322038462
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, a good point to cover. ``` is only appropriate for code _fragments_, like `x: x * 2`. For longer blocks of code, `programlisting` is more appropriate.

That said: we've got a big job ahead of us, and a lot of new tags in docbook that we could discover throughout. I'm not too worried about getting the semantics perfect on the first pass.
