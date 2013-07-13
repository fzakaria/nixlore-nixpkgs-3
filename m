From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Add package.el builder & packages
Date: Sat, 13 Jul 2013 13:10:34 +0000
Message-ID: <664.c20919661@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664#issuecomment-20919661
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any comments on this? If you guys are ok with adding ~990 packages to Nix I think this should be ready to merge. If it's too much spam, we could remove the recurseIntoAttrs so the packages won't be listed in nix-env -qa. 

I want to do a single more commit before a merge (updating all packages), so please don't click merge already.
