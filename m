From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: disable patent-encumbered code by default
Date: Mon, 24 Mar 2014 19:52:47 +0000
Message-ID: <2020.c38492400@nixpkgs.nixlore.dev>
In-Reply-To: <2020@nixpkgs.nixlore.dev>
References: <2020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2020#issuecomment-38492400
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infinality doesn't use a different color filter.

The patent-encumbered Freetype color filter algorithm takes 5 numbers as parameters. Infinality lets you change them at runtime, but you can always change them at compile time. Those input parameters are not the subject of the Microsoft patent. The algorithm itself is the subject of the patent. Infinality doesn't change the algorithm. Infinality doesn't even change the parameters by default. Can you cite some other source for why the Infinality patches aren't encumbered?
