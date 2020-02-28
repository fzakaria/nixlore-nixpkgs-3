From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Phabricator
Date: Fri, 28 Feb 2020 03:03:46 +0000
Message-ID: <81169.c592288094@nixpkgs.nixlore.dev>
In-Reply-To: <81169@nixpkgs.nixlore.dev>
References: <81169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81169#issuecomment-592288094
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We used to have a `httpd` submodule I'm pretty sure. `phabricator` is difficult to package in a clean and reproducible way for NixOS, if I recall correctly. Maybe @danbst remembers more than I do, he might even have a gist with an impure NixOS module that could be useful for you.
