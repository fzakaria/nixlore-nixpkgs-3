From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Apply patches from 2.30 branch
Date: Sun, 10 Jun 2018 15:05:05 +0000
Message-ID: <41042.c396056220@nixpkgs.nixlore.dev>
In-Reply-To: <41042@nixpkgs.nixlore.dev>
References: <41042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41042#issuecomment-396056220
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think these patches address security issues mentioned in https://github.com/NixOS/nixpkgs/issues/41748.

If you don't mind, checking and adding additional patches that address those CVEs would be great.

(we might as well fix them while we're at it!)

If merging to master it'd be good to at least have someone sanity check a few builds and monitor Hydra for the fallout.  Maybe new jobset? cc @shlevy since was involved in last binutils bump.
