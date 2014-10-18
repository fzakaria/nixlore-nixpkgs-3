From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytestring: add haskell lib
Date: Sat, 18 Oct 2014 20:43:05 +0000
Message-ID: <4571.c59628988@nixpkgs.nixlore.dev>
In-Reply-To: <4571@nixpkgs.nixlore.dev>
References: <4571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4571#issuecomment-59628988
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @Fuuzetsu oh, I've realised, that I was removing `bytestring` from cabal file if I was removing it from `default.nix` of the project. That's how I was getting the error of missing lib.
