From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: builder doesn't stop if there are missing extra libraries
Date: Sat, 08 Nov 2014 00:04:37 +0000
Message-ID: <3532.c62233732@nixpkgs.nixlore.dev>
In-Reply-To: <3532@nixpkgs.nixlore.dev>
References: <3532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3532#issuecomment-62233732
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how this can happen. Will `cabal configure` not fail with a non-zero exit code in this case?
