From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution doesn't work
Date: Mon, 01 Feb 2016 22:37:16 +0000
Message-ID: <12756.c178234275@nixpkgs.nixlore.dev>
In-Reply-To: <12756@nixpkgs.nixlore.dev>
References: <12756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12756#issuecomment-178234275
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can make it work for non-gnome I think. It should be enough for evolution to be wrapped with necessary gio modules. As for `evolution-data-server`, it's probably enough to put it in `propagatedUserEnvPkgs` and avoid the nixos module altogether.
