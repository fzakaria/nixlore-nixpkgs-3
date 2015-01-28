From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: 1.0.8 -> 2.0.0
Date: Wed, 28 Jan 2015 09:59:57 +0000
Message-ID: <5967.c71808479@nixpkgs.nixlore.dev>
In-Reply-To: <5967@nixpkgs.nixlore.dev>
References: <5967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5967#issuecomment-71808479
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's cleaner to see a revision instead of a version in a derivation name. I'd rather use a tarball + patch, like any other package starting at a stable tarball and applying patches from git. Thanks.
