From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picard: add optional qtmultimedia dependency
Date: Fri, 27 Mar 2020 18:20:28 +0000
Message-ID: <83482.r383098539@nixpkgs.nixlore.dev>
In-Reply-To: <83482@nixpkgs.nixlore.dev>
References: <83482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83482#pullrequestreview-383098539
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

double wrapping still occuring:
```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-83482]$ ./results/picard/bin/
picard                    .picard-wrapped           ..picard-wrapped-wrapped
```
unfortunately, I don't think the python wrapper accepts arguments yet...
