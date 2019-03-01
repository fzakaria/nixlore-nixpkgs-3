From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Fri, 01 Mar 2019 19:48:40 +0000
Message-ID: <49206.c468789322@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-468789322
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed for me on 19.03 with this commit https://github.com/matthewbauer/haskell-gi/commit/ac1134b8ef9b6ba8b6f06436f1975980a09a36b7

Feel free to reopen if this is still an issue.
