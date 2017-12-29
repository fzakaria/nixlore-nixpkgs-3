From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Fri, 29 Dec 2017 18:12:28 +0000
Message-ID: <32947.c354480838@nixpkgs.nixlore.dev>
In-Reply-To: <32947@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#issuecomment-354480838
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michalrus I don't really understand what you mean by `Cabal@Nix` projects, but the point of this PR was to address that issue 😄 . The idea is that your nix-shell (or nix-buffer, or whatever) env will include `haskell-ide-engine` from the same package set as your actual project, so you know it matches.
