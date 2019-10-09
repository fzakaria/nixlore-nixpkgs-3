From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geant4: 10.4.1 -> 10.5.1
Date: Wed, 09 Oct 2019 23:22:30 +0000
Message-ID: <70535.r299749846@nixpkgs.nixlore.dev>
In-Reply-To: <70535@nixpkgs.nixlore.dev>
References: <70535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70535#pullrequestreview-299749846
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks `g4py` package. I guess it needs to be updated too.

Also, I suggest we take the changes adding `meta.priority` and "fixConflicts" out of this PR to focus on bumping the version first.
