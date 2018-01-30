From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-zsh-completions only works when installed in the profile
Date: Tue, 30 Jan 2018 16:10:09 +0000
Message-ID: <34333.c361643475@nixpkgs.nixlore.dev>
In-Reply-To: <34333@nixpkgs.nixlore.dev>
References: <34333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34333#issuecomment-361643475
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that path is in my ``$fpath``.

```
 echo $fpath                                                                                                                                                                                                           [17:08:37]
/home/bart/.zprezto/modules/prompt/functions /home/bart/.zprezto/modules/archive/functions /home/bart/.zprezto/modules/git/functions /home/bart/.zprezto/modules/completion/external/src /home/bart/.zprezto/modules/helper/functions /home/bart/.zprezto/modules/utility/functions /usr/local/share/zsh/site-functions /nix/store/yczxdamr3qjqv7csy68gbfi9ns2a13b9-zsh-5.4.2/share/zsh/site-functions /nix/store/yczxdamr3qjqv7csy68gbfi9ns2a13b9-zsh-5.4.2/share/zsh/5.4.2/functions /run/current-system/sw/share/zsh/site-functions /run/current-system/sw/share/zsh/5.4.2/functions /run/current-system/sw/share/zsh/vendor-completions /nix/var/nix/profiles/default/share/zsh/site-functions /nix/var/nix/profiles/default/share/zsh/5.4.2/functions /nix/var/nix/profiles/default/share/zsh/vendor-completions /home/bart/.nix-profile/share/zsh/site-functions /home/bart/.nix-profile/share/zsh/5.4.2/functions /home/bart/.nix-profile/share/zsh/vendor-completions /etc/profiles/per-user/bart/share/zsh/site-functions /etc/profiles/per-user/bart/share/zsh/5.4.2/functions /etc/profiles/per-user/bart/share/zsh/vendor-completions
```

Anything else I can check?
