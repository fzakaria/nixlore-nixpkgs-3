From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pykerberos: take krb5 as a nativeBuildInput
Date: Sun, 24 Feb 2019 07:29:06 +0000
Message-ID: <56268.r207139140@nixpkgs.nixlore.dev>
In-Reply-To: <56268@nixpkgs.nixlore.dev>
References: <56268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56268#pullrequestreview-207139140
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that `nix-shell -I nixpkgs=. -p "python3.withPackages (ps: with ps; [ pykerberos ])" --run "python -c 'import kerberos'"` now works.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
