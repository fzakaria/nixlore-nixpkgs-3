From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Pleasant ruby
Date: Thu, 22 Jan 2015 10:58:41 +0000
Message-ID: <4677.c71003849@nixpkgs.nixlore.dev>
In-Reply-To: <4677@nixpkgs.nixlore.dev>
References: <4677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4677#issuecomment-71003849
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this change broke evaluation of
- `gist`,
- `gitlab`,
- `gitlab-shell`,
- `gem-nix`, and
- `loadRubyEnv`.

Just run `nix-env -qa` to see the errors.
