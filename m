From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Tue, 20 Aug 2019 16:22:10 +0000
Message-ID: <65041.c523089437@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-523089437
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPythonPackage` is actually a bit too much for me right now, this has been added as a comment in https://github.com/stites/pytorch-world and will be slotted for "future work." All variants of pytorch-1.2 have been built and tested on python-3.6 -- cachix binaries are also available.

I'll update this PR this week -- I've also added myself as a maintainer for this package.
