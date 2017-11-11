From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LWPAuthenOAuth: fix meta.license
Date: Sat, 11 Nov 2017 14:29:11 +0000
Message-ID: <31523.c343669039@nixpkgs.nixlore.dev>
In-Reply-To: <31523@nixpkgs.nixlore.dev>
References: <31523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31523#issuecomment-343669039
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually from [metacpan ](https://metacpan.org/pod/LWP::Authen::OAuth) :

> AUTHOR
>
> Timothy D Brody <tdb2@ecs.soton.ac.uk>
>
> Copyright 2011 University of Southampton, UK
>
> This program is free software; you can redistribute it and/or modify it under the same terms as Perl itself

So should this be `gpl1P` + `artistic1` instead? @vcunat
