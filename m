From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graph-tool: enable drawing and openmp for algorithms
Date: Tue, 17 Mar 2015 11:00:46 +0000
Message-ID: <6839.c82277067@nixpkgs.nixlore.dev>
In-Reply-To: <6839@nixpkgs.nixlore.dev>
References: <6839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6839#issuecomment-82277067
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people reading the expression it's nice to see where the various symbols come from. Having `with pkgs;` at the top defeats that. Also, users of the expressions might want to override a single dependency, say, to pass a different version than the one used by default. This is much harder to do if the function doesn't take it's dependencies individually.
