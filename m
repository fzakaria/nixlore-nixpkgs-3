From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh option 'interactiveShellInit' not respecting set value
Date: Mon, 17 Apr 2017 21:58:43 +0000
Message-ID: <24963.c294606417@nixpkgs.nixlore.dev>
In-Reply-To: <24963@nixpkgs.nixlore.dev>
References: <24963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24963#issuecomment-294606417
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann as I thought it's declared by:

```
Declared by:
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/programs/zsh/zsh.nix"

Defined by:
  "/etc/nixos/users/shells/oh-my-zsh"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/programs/zsh/zsh.nix"
  "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/programs/command-not-found/command-not-found.nix"
```

So i'm not sure why it's being appended to.
