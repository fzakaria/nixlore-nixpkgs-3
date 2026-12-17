From: "colepearson27" <colepearson27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add initialHashedPasswordFile option
Date: Thu, 17 Dec 2026 00:01:10 +0000
Message-ID: <359104.c7789891987@nixpkgs.nixlore.dev>
In-Reply-To: <359104@nixpkgs.nixlore.dev>
References: <359104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359104#issuecomment-7789891987
X-GitHub-Login: colepearson27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have the `initialHashedPasswordFile` option when defining a user. It does not seem like this would be specifically need when using `mutableUser=false` because in this case you would only need `hashedPasswordFile` because you could not set the password manually with `mutableUser=false`. However, the additional of `initialHashedPasswordFile` would be welcome because I do not currently know of a way to set the `initialHashedPasswordFile` using Nix.
