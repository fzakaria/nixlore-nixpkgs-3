From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goDeps: support fetchFromGitHub to fetch Go libs
Date: Wed, 01 Nov 2017 01:42:19 +0000
Message-ID: <19311.c340954473@nixpkgs.nixlore.dev>
In-Reply-To: <19311@nixpkgs.nixlore.dev>
References: <19311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19311#issuecomment-340954473
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@disassembler This rebuilds nothing because it does not change any derivation. You should be able to see for yourself with `nox-review` or `maintainers/scripts/rebuild-amount.sh`. Besides, rebuilding all go packages is not a mass rebuild due to the compilation speed.
