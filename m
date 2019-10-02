From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix fails
Date: Wed, 02 Oct 2019 15:25:12 +0000
Message-ID: <70250.c537545660@nixpkgs.nixlore.dev>
In-Reply-To: <70250@nixpkgs.nixlore.dev>
References: <70250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70250#issuecomment-537545660
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout - the first solution works thanks very much - I did wonder about `callCabal2nixWithOptions` but was unsure what the syntax would be. Now I am on to the next problem (really - the projects all have a symbolic link to *the* LICENSE file and building via nix seems not to be able to cope with this).

Anyhow thanks once again :)
