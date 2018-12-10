From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: unstable-2018-02-24 -> 0.22.0
Date: Mon, 10 Dec 2018 14:04:05 +0000
Message-ID: <51725.c445825889@nixpkgs.nixlore.dev>
In-Reply-To: <51725@nixpkgs.nixlore.dev>
References: <51725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51725#issuecomment-445825889
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on Darwin.

>   = note: ld: framework not found Security

Needs a dependency on `darwin.apple_sdk.frameworks.Security`.
