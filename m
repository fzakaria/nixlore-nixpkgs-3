From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mailman-web: prevent error from crashing eval
Date: Thu, 13 Feb 2020 08:24:06 +0000
Message-ID: <79869.c585608047@nixpkgs.nixlore.dev>
In-Reply-To: <79869@nixpkgs.nixlore.dev>
References: <79869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79869#issuecomment-585608047
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix I did some more research, your approach was fine, i guess nixpkgs-review will be halted if master gets a commit that disables a package, and that commit isn't present in the PR branch.
