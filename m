From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lisp-modules generation broke/flaky?
Date: Wed, 06 Dec 2017 10:15:53 +0000
Message-ID: <32344.c349595105@nixpkgs.nixlore.dev>
In-Reply-To: <32344@nixpkgs.nixlore.dev>
References: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344#issuecomment-349595105
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've currently worked around the problem by installing `lispPackages.quicklisp`, then doing a `(ql:quickload :lucerne)`/whatever. This is fine for development, but will be a pain when I want to deploy (via NixOps).

I haven't had the time to delve into the `quick-lisp-to-nix` function yet, but will do so when I get closer to wanting to deploy. If there are any pointers, that would be super helpful. Especially around the architecture of the solution. I will probably end up adding a high-level description of the process to the README.md too for clarity's sake.
