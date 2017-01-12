From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Thu, 12 Jan 2017 15:51:54 +0000
Message-ID: <21734.c272199548@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-272199548
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two different discussions going on here, that's why it's hard to make conclusions.

This PR is about (yet) another way of generating sources, I don't think it's any more controversial than the others.

I'd like for the script to live in another github repo and be packaged here just with Nix metadata, otherwise looks good.

For general "how should sources be updated" discussion, we have [enough](https://github.com/NixOS/nixpkgs/pull/20844) [issues](https://github.com/NixOS/nixpkgs/pull/15007) for [that](https://github.com/NixOS/nixpkgs/issues/15480) already.
