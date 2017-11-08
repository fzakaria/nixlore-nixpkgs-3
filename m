From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of invalid `buildPhases` argument
Date: Wed, 08 Nov 2017 13:53:22 +0000
Message-ID: <31390.c342823599@nixpkgs.nixlore.dev>
In-Reply-To: <31390@nixpkgs.nixlore.dev>
References: <31390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31390#issuecomment-342823599
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't as easy as just removing all phases arguments, some definitely will need `dontBuild`, some might be adding phases and I think some need changes to the unpacking.
