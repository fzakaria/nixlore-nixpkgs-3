From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /nix/store/.links is 29G
Date: Thu, 19 Apr 2018 05:58:40 +0000
Message-ID: <39135.c382619719@nixpkgs.nixlore.dev>
In-Reply-To: <39135@nixpkgs.nixlore.dev>
References: <39135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39135#issuecomment-382619719
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
I ran ``nix-store --optimise`` and gained 12G.
.links is now 46G.
