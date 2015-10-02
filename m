From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary caches for Haskell packages with profiling enabled?
Date: Fri, 02 Oct 2015 15:50:21 +0000
Message-ID: <10143.c145068902@nixpkgs.nixlore.dev>
In-Reply-To: <10143@nixpkgs.nixlore.dev>
References: <10143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10143#issuecomment-145068902
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, maybe it is not necessary to enable `enableLibraryProfiling` for all the current Haskell package sets. Personally, I would appreciate having this enabled for `ghc7102` and `ghcjs`. Perhaps others using some recent `lts` would appreciate that too. But maybe we don't need to enable this for older package sets not used as much.
