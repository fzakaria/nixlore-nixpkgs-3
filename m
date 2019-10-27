From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgcc_s is from bootstrap tools??
Date: Sun, 27 Oct 2019 13:57:29 +0000
Message-ID: <36947.c546697114@nixpkgs.nixlore.dev>
In-Reply-To: <36947@nixpkgs.nixlore.dev>
References: <36947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36947#issuecomment-546697114
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg 
> `libgcc` (and other compiler support libraries like `libatomic`) are GCC's own private property. Programs should be finding it from `${gcc.lib}/lib/libgcc.so` so that it always matches the version of GCC that was used to compile it.

`gcc.lib` does not exist now. Is it removed or not added yet?
