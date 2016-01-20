From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix NixOS installer tests failures introduced by nixos-rebuild changes
Date: Wed, 20 Jan 2016 09:07:18 +0000
Message-ID: <12324.c173135570@nixpkgs.nixlore.dev>
In-Reply-To: <12324@nixpkgs.nixlore.dev>
References: <12324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12324#issuecomment-173135570
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman PR #11279 was merged to master, but caused failures for the NixOS installer tests, and was reverted. This PR reverts the revert and introduces changes that fix the installer tests. I think this PR should just be merged.

(The Travis build https://travis-ci.org/NixOS/nixpkgs/builds/103556739 fails for some unrelated error in the python-packages expression).
