From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grisbi: preferences are never saved
Date: Fri, 22 Nov 2019 08:58:16 +0000
Message-ID: <73880.c557449164@nixpkgs.nixlore.dev>
In-Reply-To: <73880@nixpkgs.nixlore.dev>
References: <73880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73880#issuecomment-557449164
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @marzipankaiser That works, thank you!

I am not so familiar with NixOS yet but I was under the impression that a package should include all its required dependencies. If grisbi needs dconf, why isn't included in the grisbi nix expression? Does that make sense?
