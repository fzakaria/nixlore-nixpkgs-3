From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reworked Cassandra Module
Date: Thu, 11 Jan 2018 14:08:29 +0000
Message-ID: <31410.c356944145@nixpkgs.nixlore.dev>
In-Reply-To: <31410@nixpkgs.nixlore.dev>
References: <31410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31410#issuecomment-356944145
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this thing is pretty much complete and more polished than I initially intended. Cluster set up works on all versions of Cassandra currently in NixOS, i.e. the tests run for all versions succesfully.

I just updated the `ExitSuccessCode` of the Cassandra service and hooked the tests in to `nixos/release.nix`. The version bumps were sourced out to #33743. So this is independent of any version updates.
