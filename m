From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Apr 2022 17:53:26 +0000
Message-ID: <56227.c1089116938@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-1089116938
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What is currently holding this PR back?
> 
> It has too many changes, one of which is not viable: use flags. See start of discussion.
> 
> Some changes are viable, but are better applied in separate PRs.
> 
> Furthermore, the author seems to have stopped contributing to Nixpkgs.
> 
> As such, it seems better to close this PR than to leave it open. It can be reopened if the author reduces the scope of the changes, although a split into smaller PRs is to be preferred.
> 
> 

Definitely understandable, although for the case of use flags, aren't they essentially just global overrides? Seems like an easier way to deal with options than package by package if you want to apply something globally. Eh, this is probably a discussion for a more focused PR.
