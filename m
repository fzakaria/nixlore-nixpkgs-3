From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to resolve recursive library/test dependencies in Haskell?
Date: Fri, 04 May 2018 17:44:49 +0000
Message-ID: <34110.c386675821@nixpkgs.nixlore.dev>
In-Reply-To: <34110@nixpkgs.nixlore.dev>
References: <34110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34110#issuecomment-386675821
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti's trick is indeed the proper short-term solution. But I maintain that in the long term, separate per-component derivations is simplest correct-by-construction way to go.
