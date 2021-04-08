From: "monacoremo" <monacoremo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Thu, 08 Apr 2021 17:12:14 +0000
Message-ID: <87879.c815994690@nixpkgs.nixlore.dev>
In-Reply-To: <87879@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#issuecomment-815994690
X-GitHub-Login: monacoremo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on staging to resolve the merge conflict (rebased on `master` first by mistake, sorry for the automated review requests :-| ) and tested that `pkgs.openssl` and `pkgsMusl,openssl` evaluate and build on NixOS/x64.
