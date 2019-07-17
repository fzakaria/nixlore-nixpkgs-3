From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codespell: init at 1.15.0
Date: Wed, 17 Jul 2019 18:32:48 +0000
Message-ID: <63673.c512515499@nixpkgs.nixlore.dev>
In-Reply-To: <63673@nixpkgs.nixlore.dev>
References: <63673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63673#issuecomment-512515499
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fetchPypi is preferred for Python projects over fetchFromGitHub (or other repo fetchers) because it usually contains the same code but possibly less other unnecessary files for running the program (e.g. documentation), right?

IIRC (not sure about this) its generally preferred for python libraries but for a different reason. I think its because FRidth's automated update tooling only works with `fetchPypi` for some reason.

Otherwise I'd personally prefer to fetch straight from version control, precisely *because* it contains more files (documentation, tests).
