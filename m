From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: execute pythonImportsCheckPhase in subshell
Date: Thu, 20 Feb 2020 03:09:56 +0000
Message-ID: <80595.c588587055@nixpkgs.nixlore.dev>
In-Reply-To: <80595@nixpkgs.nixlore.dev>
References: <80595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80595#issuecomment-588587055
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build python3Packages.requests
@GrahamcOfBorg build pythonPackages.requests
@GrahamcOfBorg build python38Packages.requests
