From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull-request-template: Add the link on tests documentation?
Date: Sat, 09 Mar 2019 10:22:30 +0000
Message-ID: <57075.c471164810@nixpkgs.nixlore.dev>
In-Reply-To: <57075@nixpkgs.nixlore.dev>
References: <57075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57075#issuecomment-471164810
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there should be only one link - to tests manual. In the tests manual chapters "writing test" and "running tests" should be flipped. So the order is like this:
- how to run tests
- list of tests (non-exhaustive, just to show what can be tested - simple test, simple test with GRUB/UEFI, graphical subsystem, SQL database, network of machines with frontend and backend, declarative containers)
- how to debug tests interactively
- and finally, how to write tests

@ardumont what do you think, would that order of sections be helpful? This reordering can be done in https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/nixos-tests.xml and https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/development.xml
