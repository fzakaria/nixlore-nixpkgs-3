From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pull-request-template: Add the link on tests documentation?
Date: Sat, 09 Mar 2019 10:41:35 +0000
Message-ID: <57075.c471166004@nixpkgs.nixlore.dev>
In-Reply-To: <57075@nixpkgs.nixlore.dev>
References: <57075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57075#issuecomment-471166004
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there should be only one link - to tests manual.

I thought so as well but i was not so blunt as to propose the removal of the initial one.
Because there might have been reasons for it...

So do i adapt the commit to drop the first link?

>  In the tests manual chapters "writing test" and "running tests" should be flipped. 

Possibly. I read the full chapter prior to act on it.
But indeed, as the `writing tests` chapter is quite long.
It could possibly inhibit users from reaching `how to run tests`.
Then again, there is a toc in the manual so i'm not sure if the flipping is that needed.

> list of tests (non-exhaustive, just to show what can be tested - simple test, simple test with GRUB/UEFI, graphical subsystem, SQL database, network of machines with frontend and backend, declarative containers)

That's a good idea ;)
