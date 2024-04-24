From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS for Pentesting Overview
Date: Wed, 24 Apr 2024 19:35:46 +0000
Message-ID: <81418.c2075700107@nixpkgs.nixlore.dev>
In-Reply-To: <81418@nixpkgs.nixlore.dev>
References: <81418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81418#issuecomment-2075700107
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What support would you require? I'm happy to review related PRs @D3vil0p3r
> 
> Thank you very much. In the next days I will send you the pending PRs. My concern is mostly related to those pentesting tools that need to write in their installation folder (read only in nix store). Look for example setoolkit. It is in Nixpkgs but it cannot be used due to this. For this kind of tools (setoolkit, beef, and so on) we must find a strategy (container, patches, ...).

Volatility3 also has this issue since it's trying to resolve/write/save symbols whenever you'll use it.
Would be nice to find a workaround for those type of programs, a tool like Volatilty3 which is widely used in the forensics field needs to be able to function properly. If anyone has an idea about how this issue could be treated, I'd be happy to help for applying patches to already-existing packages.
