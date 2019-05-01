From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some gems can not be built with ruby 2.6
Date: Wed, 01 May 2019 22:26:09 +0000
Message-ID: <60676.c488461428@nixpkgs.nixlore.dev>
In-Reply-To: <60676@nixpkgs.nixlore.dev>
References: <60676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60676#issuecomment-488461428
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a general problem with ruby 2.6 also affecting for example the Fedora packaging process:
https://github.com/rubygems/rubygems/issues/2587 # the upstream issue
https://github.com/rubygems/rubygems/pull/2204 # the PR introducing the issue
https://github.com/rubygems/rubygems/pull/2596 # the PR fixing the issue for rubygems 3.0.3
