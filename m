From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: Re-add reverted Nix 2 syntax features
Date: Thu, 30 Aug 2018 08:00:49 +0000
Message-ID: <37693.c417227017@nixpkgs.nixlore.dev>
In-Reply-To: <37693@nixpkgs.nixlore.dev>
References: <37693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37693#issuecomment-417227017
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have this in practice - there was an issue recently about someone being unable to upgrade to versions due to incompatibilities in the Nix version.

As for why it's useful on stable, the main reason I can see is that it makes cherry picking patches easier.
