From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Mon, 20 Oct 2014 21:03:16 +0000
Message-ID: <4594.c59839322@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-59839322
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker 

> [x] NixOS independanant user services(that also work on osx)

This is what is implied by mocking NixOS / NixUp in the other, such as a module can work for both.  If a module is really modular, and all the needed dependencies are implemented, then this should not be a problem.

I am trying to make NixUP modules as modular as possible, by avoiding the mistake I made in NixOS.
I have an idea to enforce one aspect of the modularity, but I am not completely sure that this is desirable.
