From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Fri, 30 Nov 2012 09:33:04 +0000
Message-ID: <185.c10883406@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10883406
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> configurePhase is solved.

Awesome!

setuptools: Sorry, the thing I don't understand is: what does adding setuptools do which enables modules to be found? If I'm creating a package and get an import error for something which is in the buildInputs it seems random, and magical (to me) that adding setuptools as a buildInput would fix it. Is it something obvious, and I'm just not seeing it? It would be a great consolation if that is the case.

As you say, it's only a problem for a few packages, so we can fix it in a more elegant way later.

Either way, I'm OK with merging this.
