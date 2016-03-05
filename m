From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackagesNg: remove old, overlapping emacs package declarations
Date: Sat, 05 Mar 2016 17:26:45 +0000
Message-ID: <13376.c192693464@nixpkgs.nixlore.dev>
In-Reply-To: <13376@nixpkgs.nixlore.dev>
References: <13376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13376#issuecomment-192693464
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman Unfortunately, I don't think this is ready in its current form. It doesn't seem that you made package overrides for the packages that have custom build phases, so I think it's unlikely that any of those packages will work. Also, unless you can test the new versions of all these packages, I think it would be better to remove one package per commit so that the package maintainers can quickly revert/evaluate if there is a problem. I realize that this is significantly more work; that's why I haven't done it yet myself. :frowning:
