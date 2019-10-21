From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sphinxcontrib-devhelp: init at 1.0.1
Date: Mon, 21 Oct 2019 23:43:04 +0000
Message-ID: <71593.c544753131@nixpkgs.nixlore.dev>
In-Reply-To: <71593@nixpkgs.nixlore.dev>
References: <71593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71593#issuecomment-544753131
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix resolves the dependency graph into a direct-acyclic graph, so there's no way to have cycles. It's a known issue: https://github.com/NixOS/nixpkgs/issues/63168
