From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/maintainer-list.nix: add PGP/GPG fingerprints
Date: Fri, 05 Oct 2018 19:28:22 +0000
Message-ID: <47663.c427474421@nixpkgs.nixlore.dev>
In-Reply-To: <47663@nixpkgs.nixlore.dev>
References: <47663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47663#issuecomment-427474421
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would make sense, I agree, but I'm against "expires" field (because it's a good practice to set expiration short and updating this file all the time would be counterproductive), but I'm all for "expired" field that would mark already expired key you don't want to resign with a new expiration date.
