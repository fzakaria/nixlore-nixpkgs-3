From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 02 Jul 2020 21:07:18 +0000
Message-ID: <43795.c653220729@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-653220729
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarification. I guess one of my bigger hurdles is not what’s possible technically, but knowing what’s trechnically possible, and what role the various components (`pkgMusl`, `pkgStatic`, `static-haskell-nix` play). I am sometimes stabbing a bit in the dark, and then I am happy when I find something that works :-)

> This is because they do not pull in native/C dependencies that lack .a files; providing those is what static-haskell-nix does, 

That clarifies a lot! I guess I was just lucky in this case (which is very much real-world) :-)
