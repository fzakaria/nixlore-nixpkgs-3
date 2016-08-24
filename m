From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When a local kernel build is needed, there needs to be a way to only build modules that are actually used.
Date: Wed, 24 Aug 2016 17:02:51 +0000
Message-ID: <17949.c242137659@nixpkgs.nixlore.dev>
In-Reply-To: <17949@nixpkgs.nixlore.dev>
References: <17949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17949#issuecomment-242137659
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it might be possible to add a option to 
1) start with make tinyconfig (this is useful in and of itself)
2) take an LSMOD parameter
3) combine it with the other kernel required options

this should result in the smallest possible kernel required for the system, shouldn't it?
