From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 1.0.2 -> 1.1.3 & moved dependencies to python-modules
Date: Wed, 01 Aug 2018 06:33:05 +0000
Message-ID: <44276.c409464778@nixpkgs.nixlore.dev>
In-Reply-To: <44276@nixpkgs.nixlore.dev>
References: <44276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44276#issuecomment-409464778
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What needs to be done to get the graphite packages to batch upgrade?

Currently, our script can only deal with the version being specified in each file. If new versions are published on the same date, they would be updated simultaneously anyway.
