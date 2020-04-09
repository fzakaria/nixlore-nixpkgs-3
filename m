From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Allow version specific dependency renaming + parameter doc
Date: Thu, 09 Apr 2020 13:38:35 +0000
Message-ID: <84179.r390799963@nixpkgs.nixlore.dev>
In-Reply-To: <84179@nixpkgs.nixlore.dev>
References: <84179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84179#pullrequestreview-390799963
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Two minor remarks. Overall this looks good.

I also see the need for version specific overrides for things like (native)buildInputs.

Currently you have to "switch" on the version or name attribute in the overrides if you need different native inputs for the same crate name.

We should probably consider what larger refactoring we can do additionally to ease such pains.
