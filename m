From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `command not found: rsync` when using rsync with external host
Date: Thu, 12 Mar 2020 21:52:59 +0000
Message-ID: <82439.c598434341@nixpkgs.nixlore.dev>
In-Reply-To: <82439@nixpkgs.nixlore.dev>
References: <82439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82439#issuecomment-598434341
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay actually it's an unrelated error... Or maybe it is I have no idea but this solves it:

```
programs.zsh.enable = true;
```

I originally ran into a similar issue here: https://unix.stackexchange.com/questions/545314/nixos-ssh-with-zsh-command-not-found

There is also another github issue about this - I can't seem to find it though.
