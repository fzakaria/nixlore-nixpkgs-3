From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cc-wrapper around clang doesn't suppress default search paths
Date: Fri, 06 Feb 2015 05:48:04 +0000
Message-ID: <6164.c73186112@nixpkgs.nixlore.dev>
In-Reply-To: <6164@nixpkgs.nixlore.dev>
References: <6164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6164#issuecomment-73186112
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, although I'm not super keen on maintaining patches, the comments at the top of `cc-wrapper/default.nix` suggest that the underlying `cc` is **not** supposed to have any hardcoded search paths.
