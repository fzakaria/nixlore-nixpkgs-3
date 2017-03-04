From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.python35Packages.jupyter collides with itself (or its dependencies)
Date: Sat, 04 Mar 2017 09:38:01 +0000
Message-ID: <23466.c284140321@nixpkgs.nixlore.dev>
In-Reply-To: <23466@nixpkgs.nixlore.dev>
References: <23466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23466#issuecomment-284140321
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh, by the way, in my opinion this mode of setting up Python user environment should be made more prominent in the [documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.md), something like Quick Start for a Tranditional User (non-developer).  Currently it is somewhere in the FAQ, but it takes time to figure out that this is exactly the method that just works.

I am not sure if documentation in this format needs a FAQ section (full text search will allow to find information without reading through FAQ).  If this method is kept in FAQ, maybe at least it can be made more prominent in FAQ.

If it is ok, i may try to edit this documentation, but i am not sure if i am qualified enough yet.
