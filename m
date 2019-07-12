From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arangod default config tries to write into nix store
Date: Fri, 12 Jul 2019 10:30:34 +0000
Message-ID: <64406.c510837536@nixpkgs.nixlore.dev>
In-Reply-To: <64406@nixpkgs.nixlore.dev>
References: <64406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64406#issuecomment-510837536
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SitiSchu to be fair if we switched these directories to the appropriate `/var/*/arangodb` directories this would also cause an error based on permissions, requiring manual intervention. I think the solution to this PR is to finish and merge https://github.com/NixOS/nixpkgs/pull/40167. Do you agree?
