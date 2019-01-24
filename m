From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-universal-prefetch: init at 0.2.0
Date: Thu, 24 Jan 2019 02:38:47 +0000
Message-ID: <53436.c457044957@nixpkgs.nixlore.dev>
In-Reply-To: <53436@nixpkgs.nixlore.dev>
References: <53436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53436#issuecomment-457044957
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been working on my own idea for `nix-prefetch`: https://github.com/msteen/nix-prefetch. I think I have managed to improve upon all aspects of `nix-universal-prefetch` and have still some more ideas on how to improve it further.

@danbst Could you give me more information about that TLS support, I like to implement your suggestion. Also with regards to auto complete, I have not implemented it yet, but I do have all the information available to make it work, even considering the problem mentioned by @samueldr. The only limitation being is that for fetchers (mine supports both pointing to fetchers and extending existing fetcher calls, like package sources), I would need to keep a list of valid bogus values, or else risk producing errors.
