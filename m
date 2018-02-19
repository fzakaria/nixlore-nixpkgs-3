From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modern RabbitMQ
Date: Mon, 19 Feb 2018 18:43:56 +0000
Message-ID: <34265.c366775135@nixpkgs.nixlore.dev>
In-Reply-To: <34265@nixpkgs.nixlore.dev>
References: <34265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34265#issuecomment-366775135
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi: I’ve created a PR (#35194) to update to `3.6.15`, with various improvements to the package. Some of them are probably valid for `3.7` as well and should be merged into the `3.7` derivation as well.

I intend to merge the `3.6` update first, since we should support the latest release of that major release (see above).
