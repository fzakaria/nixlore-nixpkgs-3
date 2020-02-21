From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: add Darwin target
Date: Fri, 21 Feb 2020 17:36:08 +0000
Message-ID: <80377.c589756037@nixpkgs.nixlore.dev>
In-Reply-To: <80377@nixpkgs.nixlore.dev>
References: <80377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80377#issuecomment-589756037
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 but which is better, preferring to keep the same version between two different platforms or offering a more recent version for the other platform when one is available? I'm worried about breaking expressions and tooling that depend on the `version` field, assuming that the package has a single canonical version (example: [package search results](https://nixos.org/nixos/packages.html)).
