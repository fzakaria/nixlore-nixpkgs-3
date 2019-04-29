From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: rubygems 2.7.7 -> 3.0.3
Date: Mon, 29 Apr 2019 23:29:51 +0000
Message-ID: <60394.c487778612@nixpkgs.nixlore.dev>
In-Reply-To: <60394@nixpkgs.nixlore.dev>
References: <60394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60394#issuecomment-487778612
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be better for you if we maintained the fork in the nix-community org?

A little, I guess, but not really?

It just feels wrong to create a whole new repository for the sake of a few /tiny/ files in Nixpkgs. With a seperate repository it becomes harder to see changes to these files, harder to update them when they don't apply (_especially_ for contributors without commit access to the RubyGems fork), and just generally more ceremony to maintain.

If there were a hundred patches, or if they were huge, or if there were some canonical source for them like an upstream bug report, I could see a case for keeping them external, but it doesn't feel right to do so for a few tiny, Nixpkgs-specific changes.
