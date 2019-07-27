From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idrisPackages.sdl2: 2018-01-19 -> 0.1.1
Date: Sat, 27 Jul 2019 22:21:41 +0000
Message-ID: <65461.c515717527@nixpkgs.nixlore.dev>
In-Reply-To: <65461@nixpkgs.nixlore.dev>
References: <65461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65461#issuecomment-515717527
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! Can you add yourself as a maintainer in a separate first commit?

Done!

Oughtn't this convention be mentioned in some of:

- https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
- https://github.com/NixOS/nixpkgs/blob/master/.github/PULL_REQUEST_TEMPLATE.md
- https://github.com/NixOS/nixpkgs/blob/master/doc/meta.xml

Probably CONTRIBUTING and the manual? PULL_REQUEST_TEMPLATE seems a little late.

I did a `git log maintainers/maintainer-list.nix` to see what the convention was. I'd be happy to put together another pull request to update the documentation—or raise an issue for discussion, if that's the process.
