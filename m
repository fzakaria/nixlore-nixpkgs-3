From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: can not pair with steam controller
Date: Thu, 15 Dec 2016 21:24:01 +0000
Message-ID: <21159.c267447999@nixpkgs.nixlore.dev>
In-Reply-To: <21159@nixpkgs.nixlore.dev>
References: <21159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21159#issuecomment-267447999
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for the reply @abbradar 
unfortunately this did not solve it.

added SDL2 to multiPkgs, built and installed with `nix-env -f path_to_nixpkgs -i steam` same error in the logs 

the lib seams to be there
```
find /nix/store -iname 'libSDL2-2.0.so.0'|grep wzbcwjidyc4rwncmdzv42c0icdx7j19p
find: ‘/nix/store/q9ci39sfbkygr5gwlg061b90gazh704y-slack-2.1.2/usr’: Permission denied
/nix/store/wzbcwjidyc4rwncmdzv42c0icdx7j19p-steam-fhs/usr/lib64/libSDL2-2.0.so.0
/nix/store/wzbcwjidyc4rwncmdzv42c0icdx7j19p-steam-fhs/usr/lib64/steam-runtime/usr/lib/x86_64-linux-gnu/libSDL2-2.0.so.0
/nix/store/wzbcwjidyc4rwncmdzv42c0icdx7j19p-steam-fhs/usr/lib32/libSDL2-2.0.so.0
/nix/store/wzbcwjidyc4rwncmdzv42c0icdx7j19p-steam-fhs/usr/lib32/steam-runtime/usr/lib/i386-linux-gnu/libSDL2-2.0.so.0
```

but the same error
