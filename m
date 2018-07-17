From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Tue, 17 Jul 2018 22:10:51 +0000
Message-ID: <43559.c405744935@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#issuecomment-405744935
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti this PR fixes several macos haskell packages in pragmatic way, without sacrificing much. It does not touch buildInputs, just renames paths.

While I agree there should be a discussion about how different haskell dependencies are handled and propagated, I'd prefer we either merge these or revert cross compilation fixes that got us here, to be able to build macos again.
