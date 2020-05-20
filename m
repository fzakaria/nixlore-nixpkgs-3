From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 0.2.1 -> 0.5.0
Date: Wed, 20 May 2020 17:19:54 +0000
Message-ID: <84408.r415553343@nixpkgs.nixlore.dev>
In-Reply-To: <84408@nixpkgs.nixlore.dev>
References: <84408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84408#pullrequestreview-415553343
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Builds and the binary starts :+1:. Can't speak to your changes, sry :)

Please add quotation marks for the url in `meta.homepage` (RFC 45), while you're at it. And maybe also add `meta.platform`, otherwise I think the package will not be built by Hydra (see [manual ch. 7.1](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes)).
