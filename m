From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc update
Date: Thu, 07 Jun 2018 19:58:16 +0000
Message-ID: <41640.rc193871315@nixpkgs.nixlore.dev>
In-Reply-To: <41640.patch.09c7befed125@nixpkgs.nixlore.dev>
References: <41640@nixpkgs.nixlore.dev> <41640.patch.09c7befed125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41640#discussion_r193871315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -133,8 +133,9 @@ in
>            will set up automatically for each build.  This prevents
>            impurities in builds by disallowing access to dependencies
>            outside of the Nix store. This isn't enabled by default for

The sentence looks a bit out of context after mentioning performance.
How about?

```
This prevents impurities in builds by disallowing access to dependencies outside of the Nix store with network- and mount namespaces.
```
