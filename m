From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pypandoc: 1.4 -> 2019-03-01
Date: Sun, 12 May 2019 11:24:52 +0000
Message-ID: <56592.c491587110@nixpkgs.nixlore.dev>
In-Reply-To: <56592@nixpkgs.nixlore.dev>
References: <56592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56592#issuecomment-491587110
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Twey It looks like you're really close to a merge. If you can address the comments above, specifically about adding a comment on choice of revision and the version string I'm sure everyone would be happy to commit.

PS. from the nixpkgs manual, regarding version string:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".
