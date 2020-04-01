From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `location.provider` exist?
Date: Wed, 01 Apr 2020 23:37:09 +0000
Message-ID: <84013.c607541349@nixpkgs.nixlore.dev>
In-Reply-To: <84013@nixpkgs.nixlore.dev>
References: <84013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84013#issuecomment-607541349
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also exists for the redshift module. This was done on my request in https://github.com/NixOS/nixpkgs/pull/64309, since both redshift and clight would have exactly the same options for location.
