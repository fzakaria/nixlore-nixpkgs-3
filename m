From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides not applied to replaceStdenv's argument. Breaks ccacheStdenv
Date: Mon, 03 Jan 2022 14:47:58 +0000
Message-ID: <62121.c1004142471@nixpkgs.nixlore.dev>
In-Reply-To: <62121@nixpkgs.nixlore.dev>
References: <62121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62121#issuecomment-1004142471
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status of this? I'm attempting to use ccache, and getting:

```
error: attribute 'override' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/ccache.nix:55:54
```

Which is a pretty confusing error. Is that this issue? How am I supposed to use ccache?
