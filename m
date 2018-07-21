From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Sat, 21 Jul 2018 11:27:10 +0000
Message-ID: <43825.c406789246@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406789246
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good optimization, given that `lib` prefix is always required in general - I thought it's a convention,  but maybe we can rebuild nixpkgs and see? Maybe we should allow an escape hatch to override skipping?

@dezgeg I think we can get through staging quickly if we pick a solution that doesn't require lots of overrides.
