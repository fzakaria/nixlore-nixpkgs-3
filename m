From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Sat, 04 Apr 2020 00:22:29 +0000
Message-ID: <73113.c608887524@nixpkgs.nixlore.dev>
In-Reply-To: <73113@nixpkgs.nixlore.dev>
References: <73113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113#issuecomment-608887524
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@immae your edit sums up the situation nicely. Not something I put in place, and easily overridden if you read through `apache` documentation to understand how merging happens.

That being said... the situation in this module is less than perfect. I have spent some time trying to work through a solution to this but unfortunately ran into some roadblocks. I'm hoping to come up with a solution to improve things at some point in the future.
