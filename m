From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: splitString, fix string comparison, use eqStrings instead
Date: Sun, 16 Mar 2014 10:54:38 +0000
Message-ID: <1774.c37754089@nixpkgs.nixlore.dev>
In-Reply-To: <1774@nixpkgs.nixlore.dev>
References: <1774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1774#issuecomment-37754089
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably the `==` operator should just ignore context. I can't really think of any cases where comparing context might be useful.
