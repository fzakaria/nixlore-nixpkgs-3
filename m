From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: add a callStack2nix function
Date: Thu, 16 May 2019 19:20:25 +0000
Message-ID: <61067.c493198365@nixpkgs.nixlore.dev>
In-Reply-To: <61067@nixpkgs.nixlore.dev>
References: <61067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067#issuecomment-493198365
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One passing comment on names: the name of all these functions follow the same [call]Foo2nix convention, but they produce very different things. Some produce .nix files, some produce whole packages. Plus, the call* variants often do very different things than the tool they call. It's impossible to keep them straight.

I'm not sure there's anything to be done about it in this issue, but since I was in the neighborhood, I thought I'd throw it out there.
