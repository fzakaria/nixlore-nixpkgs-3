From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: exclude default files recursively
Date: Thu, 19 Nov 2026 12:46:24 +0000
Message-ID: <590057.r5975233963@nixpkgs.nixlore.dev>
In-Reply-To: <590057@nixpkgs.nixlore.dev>
References: <590057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590057#pullrequestreview-5975233963
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119124624.4ks3oh8dIWbZrHfXmv7A3MPC-_gXLs5GNDkYTM9egQc@z>

> Perhaps the other file name entries are also broken?

The other entries are all defaults we copied from treefmt-nix. I believe it is intentional that their defaults target top-level files, although I agree for nixpkgs some may make sense targeting nested files too (especially `package-lock.json`).

Need to check the treefmt docs on how it handles include/exclude patterns.
