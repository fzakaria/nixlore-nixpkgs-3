From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: add missing "patchShebangs configure"
Date: Wed, 25 Apr 2018 14:55:27 +0000
Message-ID: <39481.c384317121@nixpkgs.nixlore.dev>
In-Reply-To: <39481@nixpkgs.nixlore.dev>
References: <39481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39481#issuecomment-384317121
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if it will help with the transient test failure (I was not able to reproduce it), but I suggest bumping notmuch to 0.26.1 at the same time. Builds ok for me against staging-18.03. See PR #39487
