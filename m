From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: fix build
Date: Thu, 10 Jan 2019 22:41:42 +0000
Message-ID: <53722.c453283631@nixpkgs.nixlore.dev>
In-Reply-To: <53722@nixpkgs.nixlore.dev>
References: <53722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53722#issuecomment-453283631
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build, but shouldn't a python module use `buildPythonPackage`?

Though that's outside the scope of this pr.
