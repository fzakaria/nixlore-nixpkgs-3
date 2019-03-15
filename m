From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building eclipse 3.5.2 in old nixpkgs from 2010 (aside: referencing "expired" binary caches)
Date: Fri, 15 Mar 2019 08:47:07 +0000
Message-ID: <57666.c473204661@nixpkgs.nixlore.dev>
In-Reply-To: <57666@nixpkgs.nixlore.dev>
References: <57666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57666#issuecomment-473204661
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Keeping all version in-tree would require some kind of policy for choosing the moment we give up on updating the deps.

2. Maybe if it is a problem only with `stdenv`, we should just document how to get the list of things to fetch, and how to prefetch them using a fresh Nixpkgs checkout?
