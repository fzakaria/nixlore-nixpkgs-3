From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 00:52:33 +0000
Message-ID: <22056.c274667375@nixpkgs.nixlore.dev>
In-Reply-To: <22056@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#issuecomment-274667375
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes! Thank you!

Due to:

> a) ansible is an application, not a package, so move it out of python-packages.nix

I think we should separately patch stable and merge this PR (which I think is a nice improvement.)

> This PR covers both security fixes, new branch of code (2.1.x) as well as refactoring of the builder (less code, yeay!!) which may be OK for unstable but not necessarily 16.09.

Agreed, looks great :) thank you.

> Should we mark ansible 1 as broken as no fix has been released?

I don't _think_ so, not yet, let's hope they release an update soon?

Can you provide a patch for 16.09?
