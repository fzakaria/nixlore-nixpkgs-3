From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mozc, a Japanese input method from Google.
Date: Mon, 18 May 2015 18:41:39 +0000
Message-ID: <7104.c103166719@nixpkgs.nixlore.dev>
In-Reply-To: <7104@nixpkgs.nixlore.dev>
References: <7104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7104#issuecomment-103166719
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the mozc derivation to use clangStdenv instead of using clang as a build input.
