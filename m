From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell infra: Make sure packages get custom stdenv
Date: Tue, 22 Aug 2017 21:09:28 +0000
Message-ID: <28478.c324152518@nixpkgs.nixlore.dev>
In-Reply-To: <28478@nixpkgs.nixlore.dev>
References: <28478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28478#issuecomment-324152518
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti What I've done is https://github.com/NixOS/nixpkgs/compare/master...obsidiansystems:more-sierra-hack#diff-209cb9d64e0f91ce90d31759e43bba01R48 That could be rewritten, but I'd think that if `callPackage` provides self, which it will because of the `pkgs` in `mkScope`'s definition, it might as well provide the right one.
