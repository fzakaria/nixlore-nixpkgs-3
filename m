From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.simpleldap: remove
Date: Thu, 19 Jul 2018 07:48:45 +0000
Message-ID: <43782.c406186881@nixpkgs.nixlore.dev>
In-Reply-To: <43782@nixpkgs.nixlore.dev>
References: <43782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43782#issuecomment-406186881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just remove this package: It hasn't been updated since 2014 and its only dependent, inginious, is marked as broken since https://github.com/NixOS/nixpkgs/commit/611116823a13930caf2bf0402300b9b523efb92b. Inginious should either be updated to the most recent version, which replaces `simpleldap` by `ldap3` or completely removed as @layus suggested in https://github.com/NixOS/nixpkgs/pull/31975#issuecomment-346647857.
