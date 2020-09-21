From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build working standalone executables using racket
Date: Mon, 21 Sep 2020 18:42:45 +0000
Message-ID: <11698.c696298443@nixpkgs.nixlore.dev>
In-Reply-To: <11698@nixpkgs.nixlore.dev>
References: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698#issuecomment-696298443
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still issue here:
> 
> ```
> [az@thinky:~/Work/color-search]$ raco exe --gui ./color-search.rkt 
> 
> [az@thinky:~/Work/color-search]$ ./color-search 
> ffi-lib: couldn't open "libglib-2.0.so.0" (libglib-2.0.so.0: cannot open s
> hared object file: No such file or directory)                            
>   context...:
>    '#%embedded:g4382:glib: [running body]
>    ...
> ```

Could this be patchelf'e or does it use dlopen?
