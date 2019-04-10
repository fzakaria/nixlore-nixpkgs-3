From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-merge: init at 1107
Date: Wed, 10 Apr 2019 13:21:34 +0000
Message-ID: <58994.c481688084@nixpkgs.nixlore.dev>
In-Reply-To: <58994@nixpkgs.nixlore.dev>
References: <58994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58994#issuecomment-481688084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factoring out Sublime packages into a common expression can wait to future pull requests. However, I would like to see all the non-Merge-specific deviations from the Text expression to be applied there as well, in order to make the future unification easier. Basically, we want a minimal `git diff --no-index pkgs/applications/editors/sublime/3/common.nix pkgs/applications/version-management/sublime-merge/common.nix`.
