From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redshift-gtk: Can't find GTK
Date: Wed, 30 Sep 2015 11:04:59 +0000
Message-ID: <10097.c144362065@nixpkgs.nixlore.dev>
In-Reply-To: <10097@nixpkgs.nixlore.dev>
References: <10097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10097#issuecomment-144362065
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the following collision as well:

> collision between ‘/nix/store/b2x4jlq82gwh25qq3qgvfc2y1jrwlmr7-shared-mime-info-1.5/share/mime/aliases’ and ‘/nix/store/2vvhsqv6mn1zbcs0yyhyg6gqb54sjb1n-claws-mail-3.11.1/share/mime/aliases’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages.

It would be nice to fix this in the same go. I _assume_ `shared-mime-info`'s ought to take precedence, but IANAL.
