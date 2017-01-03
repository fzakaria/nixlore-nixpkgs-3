From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.html5lib: revert the update
Date: Tue, 03 Jan 2017 12:41:46 +0000
Message-ID: <21544.c270106317@nixpkgs.nixlore.dev>
In-Reply-To: <21544@nixpkgs.nixlore.dev>
References: <21544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21544#issuecomment-270106317
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having two versions of html5lib is not a good idea, especially with their versioning scheme. I can't even read those version numbers without a finger.
Upstream code changes are significant, not sure if we can backport them as patches.
Revert seems like the lesser evil. What will be the full impact of a revert?

Short of checking everything reverse-depending on html5lib, is there any simpler heuristic to see what else broke with the update?
