From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.lib.buildStackProject: allow passing in a custom GHC version.
Date: Sun, 12 Jun 2016 22:59:31 +0000
Message-ID: <15989.c225465678@nixpkgs.nixlore.dev>
In-Reply-To: <15989@nixpkgs.nixlore.dev>
References: <15989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15989#issuecomment-225465678
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti all Stack projects tracking current LTS and using `haskell.lib.buildStackProject` are essentially broken until this PR is merged, due to the default compiler changing to GHC 8 in recent Nixpkgs.
