From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idrisPackages.optparse: init at 2016-06-18 [wip]
Date: Wed, 28 Sep 2016 20:31:37 +0000
Message-ID: <19018.c250290540@nixpkgs.nixlore.dev>
In-Reply-To: <19018@nixpkgs.nixlore.dev>
References: <19018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19018#issuecomment-250290540
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package also requires [lens](https://github.com/idris-hackers/idris-lens), which _also_ doesn't compile with new versions of Idris. Nor does it have a README (https://github.com/idris-hackers/idris-lens/issues/4), nor does it have a license (https://github.com/idris-hackers/idris-lens/issues/5). I'm going to try to fix up that project with a few PRs, but it might take a minute. I'll update here when done.
