From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Thu, 10 Dec 2015 15:04:40 +0000
Message-ID: <11557.c163652131@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163652131
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally no one had a problem and there had not been any legal issues. Google has an issue cause of their firm policy not because of any law. Te problem is on their side and I don't see a need to obey any company policies.

However cause we didn't had any issues yet does not mean that there aren't any. Git tracks every ownership historically so that is our `AUTHORS` file. Why should the details within `.git/*` count less than a dedicated `AUTHORS` file.

I would create an `AUTHORS` file containing instructions on how to create the list with `git` commands. For packaged snapshots without the git repo I would let a script generate the list and replace the `AUTHORS` file with it's output.

The signing stuff won't work. For example I am living in Austria and my countries law prohibits the transfer of copyright and that is just one legal incompatibility, their will be much more in an international project (besides that this hole thing sounds pretty bad and frightens me).

For the `LICENSE` file: Do we really need a copyright notice in there? As pointed out previously this might not apply at all. Because who ever is mentioned their doesn't automatically derive all our copyrights. Does this fulfill any actual purpose? What about a simple hint that code belongs to the one who wrote it and to look at the `AUTHORS` file to get an idea on how to find out who wrote a specific potion of code.
