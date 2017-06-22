From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-dogpile-cache: do not depend on dogpile_core
Date: Thu, 22 Jun 2017 05:24:14 +0000
Message-ID: <26751.c310278785@nixpkgs.nixlore.dev>
In-Reply-To: <26751@nixpkgs.nixlore.dev>
References: <26751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26751#issuecomment-310278785
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The import issue seems to be namespace related, but if it doesn't need this package, then indeed let's drop it.
