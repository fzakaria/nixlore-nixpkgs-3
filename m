From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python36: Problem using Pillow
Date: Fri, 07 Sep 2018 23:30:04 +0000
Message-ID: <46314.c419592094@nixpkgs.nixlore.dev>
In-Reply-To: <46314@nixpkgs.nixlore.dev>
References: <46314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46314#issuecomment-419592094
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see ... as usual, I botched the syntax, should have been doing: ` nix-shell -p 'python36.withPackages (ps: [ps.pillow])'` ... almost there, I think.
