From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Idea: separate directory for each node package instead of using single `node-packages.nix`
Date: Wed, 27 Sep 2017 04:24:58 +0000
Message-ID: <28009.c332405187@nixpkgs.nixlore.dev>
In-Reply-To: <28009@nixpkgs.nixlore.dev>
References: <28009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28009#issuecomment-332405187
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the thing I had in mind is something along [these lines](https://github.com/NixOS/nixpkgs/issues/13103#issuecomment-186148878) (as cited [here](https://github.com/NixOS/nixpkgs/issues/14532)), where we lose the global nodePackages for libraries, encourage users with their own projects to use`node2nix` or a similar tool to generate their own nodePackages sets. Then end-user Node applications (mostly command-line utilities), I guess, could live in Nixpkgs top-level.

But you'd be right to note that going that route also means giving some things up.
