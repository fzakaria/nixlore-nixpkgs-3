From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Wed, 04 May 2016 20:23:10 +0000
Message-ID: <15227.c216991423@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-216991423
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have `nixpkgs-lint`. I'm not sure how good it is, but it probably does catch a few issues that currently exist in the Nixpkgs tree. Generally speaking, if you notice that a package has bogus or missing meta information, the best way forward is to open a PR that fixes the issue.
