From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a command_not_found_handler for zsh
Date: Thu, 03 Mar 2016 23:29:37 +0000
Message-ID: <13608.c192019121@nixpkgs.nixlore.dev>
In-Reply-To: <13608@nixpkgs.nixlore.dev>
References: <13608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13608#issuecomment-192019121
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now the difference is that @fare and I are on 16.03, you are using 15.09.

```
zsh 464 # nix-channel --list
nixos https://nixos.org/channels/nixos-unstable-small
```

`sox` does exist when I search for it with `nix-env -qaP sox`.
