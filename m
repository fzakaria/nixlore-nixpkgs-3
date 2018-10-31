From: "cryptix" <cryptix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ssb: add build dependency
Date: Wed, 31 Oct 2018 01:33:28 +0000
Message-ID: <49473.c434529843@nixpkgs.nixlore.dev>
In-Reply-To: <49473@nixpkgs.nixlore.dev>
References: <49473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49473#issuecomment-434529843
X-GitHub-Login: cryptix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nevermind, after reading up on ssb-npm, I see what the issue is. It's going to be a real pain integrating this into the nix infrastructure.

yup. That is why I think a second channel / git tree that’s imports <nixpkgs> would be the most sensible.

People could use the generate.sh to clone their own or trust a published version through a channel.
