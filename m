From: "x80486" <x80486@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Package Request] Gradle (auto) completion
Date: Sat, 04 Aug 2018 00:53:26 +0000
Message-ID: <42799.c410409753@nixpkgs.nixlore.dev>
In-Reply-To: <42799@nixpkgs.nixlore.dev>
References: <42799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42799#issuecomment-410409753
X-GitHub-Login: x80486
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a bug because right now that I'm on it, I should also have auto-completion for Git commands (due to the fact that I have `bash-completion`), and it doesn't work either.

I even added `/home/gorre/.nix-profile/share/` to `$XDG_DATA_DIRS`, but still, nothing going on there:

```shell
[gorre@uplink kotlin-grpc]$ echo $XDG_DATA_DIRS
/home/gorre/.nix-profile/share/:/home/gorre/.local/share/flatpak/exports/share/:/var/lib/flatpak/exports/share/:/usr/local/share/:/usr/share/
```

Thanks for the effort!
