From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Sort the maintainer-list
Date: Thu, 16 Jan 2020 16:47:36 +0000
Message-ID: <77784.c575241592@nixpkgs.nixlore.dev>
In-Reply-To: <77784@nixpkgs.nixlore.dev>
References: <77784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77784#issuecomment-575241592
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should have been sorted in the first place, with a CI check. But that's just personal opinion. I don't like it when things are... disorderly. But this is all just bikeshedding anyway.

This is unlikely to work with a file changed this often, for the same reason all-packages.nix can’t be sorted. You can test that it’s sorted at the HEAD of the PR, but unless you want to rerun CI against the merge for every  PR that touches this file every time any commit is added to master that touches it, it will still get unsorted when merged.
