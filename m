From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bins: init at 1.1.29 (plus perl dependencies)
Date: Fri, 20 May 2016 16:45:56 +0000
Message-ID: <15550.c220657826@nixpkgs.nixlore.dev>
In-Reply-To: <15550@nixpkgs.nixlore.dev>
References: <15550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15550#issuecomment-220657826
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, problem, and in any case the `nix-generate-from-cpan` tool is far from polished. It sometimes misses dependencies that will have to be added manually. I think your changes in perl-packages are just fine, the only issues I found were the ones I pointed out.
