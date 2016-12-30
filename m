From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size: go applications depend on go compiler
Date: Fri, 30 Dec 2016 00:15:58 +0000
Message-ID: <21397.c269713870@nixpkgs.nixlore.dev>
In-Reply-To: <21397@nixpkgs.nixlore.dev>
References: <21397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21397#issuecomment-269713870
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think it's [this little bit of evil](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix#L44-L46) that's responsible for the smaller closure size for fzf and friends.
