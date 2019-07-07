From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Sun, 07 Jul 2019 04:45:02 +0000
Message-ID: <58464.c508971073@nixpkgs.nixlore.dev>
In-Reply-To: <58464@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#issuecomment-508971073
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few notes from trying this out.
- a switch fails because `/dev/sda` doesn't exist, root appears to be `/dev/vda` instead
- `digitalocean-entropy-seed` service seems to fail due to munpack `tempdesc.txt: File exists`

Besides these minor issues it seems to be working pretty well though!
