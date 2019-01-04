From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 18.14.18 -> 18.16.1
Date: Fri, 04 Jan 2019 10:52:07 +0000
Message-ID: <53376.c451412501@nixpkgs.nixlore.dev>
In-Reply-To: <53376@nixpkgs.nixlore.dev>
References: <53376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53376#issuecomment-451412501
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej the error I get looks fishy. Please have a look!

[nix-shell:~/.cache/nix-review/pr-53376]$ clickhouse
: CommandLine Error: Option 'x86-use-base-pointer' registered more than once!
LLVM ERROR: inconsistency in registered CommandLine options
