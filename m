From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml modules needed for XAPI (XenServer)
Date: Fri, 17 Jul 2015 18:37:20 +0000
Message-ID: <8672.c122369100@nixpkgs.nixlore.dev>
In-Reply-To: <8672@nixpkgs.nixlore.dev>
References: <8672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8672#issuecomment-122369100
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So would it be possible to change to fetchFromGithub lazily in
> further updates as well, just as there are so many packages involved
> to get XAPI in?

Are you suggesting that there are too many packages involved in this PR
to go through all of them?

> do you know of a way of introducing deprecation warnings for
> the old names and leave them as links to the new names?

No (but there is a hint at the bottom of all-packages.nix). Maybe you
should ask on the mailing-list.
