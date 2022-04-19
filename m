From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37.withPackages has broken venv module
Date: Tue, 19 Apr 2022 12:57:49 +0000
Message-ID: <88711.c1102621036@nixpkgs.nixlore.dev>
In-Reply-To: <88711@nixpkgs.nixlore.dev>
References: <88711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88711#issuecomment-1102621036
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.7 will be part of release 22.11 ( [link to matrix](https://matrix.to/#/!VjfUzaKsXokUdnQcvP:nixos.org/$8xeaYA2VCWJhh53bgtxTfNkF91suZR3ajpmpBvu5AFw?via=nixos.org&via=matrix.org&via=nixos.dev) ), but probably removed later.

I suggest we close this issue by default even if not solved if we reach a point where 3.7 is not part of nixpkgs anymore.

Though it would be preferable to have a fix before then.
