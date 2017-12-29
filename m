From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "hslib: Function to extract the haskell build inputs of a package.""
Date: Fri, 29 Dec 2017 18:05:05 +0000
Message-ID: <33158.c354479913@nixpkgs.nixlore.dev>
In-Reply-To: <33158@nixpkgs.nixlore.dev>
References: <33158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33158#issuecomment-354479913
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm very frustrated about this. Isn't this exactly what you suggested in https://github.com/NixOS/nixpkgs/pull/23023 , which you used as justification to revert 3001b821c9b4908d7060b9e384ccae620107a25f and feffadefed82290a536c5436e81840f317a87e91 ?

I would like to have a generic way to access the haskell build inputs of a given haskell package in the exact same way as we build the nix-shell env, without a hack like `(builtins.head p.env.nativeBuildInputs)`, which I have been using since March when you reverted my commits. Please, tell me how you would like me to do that.
