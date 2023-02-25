From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Convert natural deduction to MathML
Date: Sat, 25 Feb 2023 17:40:34 +0000
Message-ID: <57595.c1445166663@nixpkgs.nixlore.dev>
In-Reply-To: <57595@nixpkgs.nixlore.dev>
References: <57595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57595#issuecomment-1445166663
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

might be worth doing as wikipedia and others do and write all this as latex, then render it in the browser with something like [LaTeX.js](https://latex.js.org/). that mathm, while pretty, is at odds with moving the nixpkgs docs to use nixos-render-docs (if that is even ever a goal)
