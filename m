From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Easy to check to be unquestionably good changes
Date: Tue, 24 Mar 2015 22:38:42 +0000
Message-ID: <6968.c85721122@nixpkgs.nixlore.dev>
In-Reply-To: <6968@nixpkgs.nixlore.dev>
References: <6968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6968#issuecomment-85721122
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c) `config`uring options early actually prevents dependent options in the derivation function from evaluating while overrides do not. This actually was an issue in https://github.com/NixOS/nixpkgs/pull/6969. But this might be a problem with `makeOverridable` not with overrides as a concept in general.
