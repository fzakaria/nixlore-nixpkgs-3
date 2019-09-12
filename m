From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Thu, 12 Sep 2019 14:12:17 +0000
Message-ID: <67413.c530844877@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-530844877
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently working on `angr`, and I use NixOS, so I naturally started to write nix expressions for its components.

I have only submitted a PR for "external packages" (packages not developed by the `angr` developpers), but I already have the expressions working for the rest of the components (`claripy`, `cle`, `pyvex`, `ailment`, `archinfo`, and `angr` itself): see [the branch `angr` of my nixpkgs fork](https://github.com/Pamplemousse/nixpkgs/tree/angr).

This still needs a bit of work, especially around running the tests, but I am getting there!
