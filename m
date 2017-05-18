From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make NixOS module to update apropos database
Date: Thu, 18 May 2017 00:32:48 +0000
Message-ID: <14472.c302268014@nixpkgs.nixlore.dev>
In-Reply-To: <14472@nixpkgs.nixlore.dev>
References: <14472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14472#issuecomment-302268014
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how `man` is supposed to work with `nix` on a non-NixOS system.  All I can say is that I have this on my NixOS system:

```
lrwxrwxrwx 1 root root 81 Dec 31  1969 /run/current-system/sw/share/man/man1/tmux.1.gz -> /nix/store/qix8p6ipq0nsjx967jzikq80bxmayj1p-tmux-2.3-man/share/man/man1/tmux.1.gz
```

Maybe 94627e658beabf2b4c766d31afa273a55879b46a is relevant?
