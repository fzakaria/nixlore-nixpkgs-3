From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hard-coded /usr/share in canon-cups-ufr2-2.90
Date: Wed, 18 Jan 2017 09:36:59 +0000
Message-ID: <21955.c273427742@nixpkgs.nixlore.dev>
In-Reply-To: <21955@nixpkgs.nixlore.dev>
References: <21955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21955#issuecomment-273427742
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about how cups driver works: Are they executables or shared objects? We have libredirect to work around such a assumptions. It will rewrite paths according to a `NIX_REDIRECTS` environment variable. An example is present in the teamspeak package: `pkgs/applications/networking/instant-messengers/teamspeak/client.nix`
