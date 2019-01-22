From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darcs build failure after recent haskell update
Date: Tue, 22 Jan 2019 07:15:56 +0000
Message-ID: <53433.c456294746@nixpkgs.nixlore.dev>
In-Reply-To: <53433@nixpkgs.nixlore.dev>
References: <53433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53433#issuecomment-456294746
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out how to use Cabal 2.2.0.1 from hackage-packages with overrideScope, but unfortunately Cabal 2.2.0.1 itself doesn't build :-(  Probably some kind of issue with the containers dependency - ("Data.Map.insertWith' is gone. Use Data.Map.Strict.insertWith").
