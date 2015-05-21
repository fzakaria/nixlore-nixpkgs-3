From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Refactor Agda build support
Date: Thu, 21 May 2015 06:19:26 +0000
Message-ID: <7769.c104151743@nixpkgs.nixlore.dev>
In-Reply-To: <7769@nixpkgs.nixlore.dev>
References: <7769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7769#issuecomment-104151743
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu It didn't say it timed out, but the log sure looks like the build was killed externally. I just ran `nix-build -A AgdaSheaves -A agdaPrelude -A pretty -A TotalParserCombinators -A bitvector -A agdaBase -A AgdaStdlib '<nixpkgs>'` common on my machine, and everything built just fine.
