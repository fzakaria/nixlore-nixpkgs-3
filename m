From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Tue, 21 Oct 2014 09:17:57 +0000
Message-ID: <4594.c59900376@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-59900376
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker , as soon as the mock is in place on both sides, the best way would be to add a NixUP back-end to program / services which can support it.  One easy way to contribute would be to add a user.resourceFiles where we have environment.etc definitions.
