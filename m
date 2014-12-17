From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a script to add git branches for each channel.
Date: Wed, 17 Dec 2014 22:39:02 +0000
Message-ID: <5362.c67409955@nixpkgs.nixlore.dev>
In-Reply-To: <5362@nixpkgs.nixlore.dev>
References: <5362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5362#issuecomment-67409955
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I will integrate nixos-version, and an additional way for Nix users, such that in addition to the latest channels, we can have:

```
  channels/current-system
  channels/user/nixos  # mirror of the nixos channel of the current user
  channels/root/nixos  # mirror of the nixos channel of the root user.
```

And then I will update the documentation, such that we have only one way to fetch all the channel references.
