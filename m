From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: how to mkDerivation with no srcs
Date: Fri, 17 Mar 2017 17:11:31 +0000
Message-ID: <23971.c287415077@nixpkgs.nixlore.dev>
In-Reply-To: <23971@nixpkgs.nixlore.dev>
References: <23971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23971#issuecomment-287415077
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However we fix it, the statement

> One of these must be set.

must be qualified in some way, because right now it's flatly untrue? It's only true if you're using the default unpack phase.
