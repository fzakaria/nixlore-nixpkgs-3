From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solr: 4.10.3 -> 7.5.0, refactor service to reflect major changes in version bump
Date: Wed, 31 Oct 2018 01:15:42 +0000
Message-ID: <49283.c434526750@nixpkgs.nixlore.dev>
In-Reply-To: <49283@nixpkgs.nixlore.dev>
References: <49283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49283#issuecomment-434526750
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir Given this entirely breaks compatibility with previous module/package, but previous module/package is now entirely unsupported by upstream (and has CVEs against it...) what is the plan as far as which versions of NixOS this will land in?
