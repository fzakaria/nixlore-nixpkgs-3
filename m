From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests: update base16 hash to more conventional base32 hash
Date: Sun, 24 Feb 2019 20:00:12 +0000
Message-ID: <55468.c466811182@nixpkgs.nixlore.dev>
In-Reply-To: <55468@nixpkgs.nixlore.dev>
References: <55468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55468#issuecomment-466811182
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed https://github.com/ryantm/nixpkgs-update/issues/106#issuecomment-463162973 and in the previous comment, @FRidh and I are in favor of just using base32 exclusively for simplicity and consistency with the rest of nixpkgs (and for consistency with non-pypi python packages), in which case this PR can be merged and we should update the python manual guidelines.  That said, I doubt either of us feels that strongly about it; any objections @dotlambda?
