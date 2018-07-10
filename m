From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate propagatedUserEnvPkgs
Date: Tue, 10 Jul 2018 13:43:32 +0000
Message-ID: <43049.c403826829@nixpkgs.nixlore.dev>
In-Reply-To: <43049@nixpkgs.nixlore.dev>
References: <43049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43049#issuecomment-403826829
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note there are also some occurrences of `propagatedUserEnvPackages` (https://github.com/NixOS/nixpkgs/pull/34798).

I like to see this removed, because I think we should be able to run everything directly from the store. At the same time, I know some people like to be able to install individual packages and let them be discovered automatically, in which case this attribute is sometimes needed for dependencies.
