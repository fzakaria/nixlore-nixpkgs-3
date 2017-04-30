From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: standardize multi-versioning suffix pattern in all-packages.nix
Date: Sun, 30 Apr 2017 22:22:38 +0000
Message-ID: <17625.c298261280@nixpkgs.nixlore.dev>
In-Reply-To: <17625@nixpkgs.nixlore.dev>
References: <17625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17625#issuecomment-298261280
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be noted that in practice single version components are joined with the attribute differently than multiple version components: the former tend to have no separator and the latter tend to be separated by underscores. (Personally I also like this arrangement.) See the classification of `python-packages.nix` at https://github.com/NixOS/nixpkgs/pull/25261#issuecomment-298260713.
