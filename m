From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: 2.0.16 -> 2.0.18
Date: Sat, 15 Dec 2018 09:59:29 +0000
Message-ID: <52187.c447555926@nixpkgs.nixlore.dev>
In-Reply-To: <52187@nixpkgs.nixlore.dev>
References: <52187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52187#issuecomment-447555926
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have moved some of the dependencies to `checkInputs` since they are only used for unit tests (which are disabled). I also removed two unused dependencies from the spacy derivation.
