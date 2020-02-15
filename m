From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` from the installation media unable to handle `builtins.fetchGit`
Date: Sat, 15 Feb 2020 04:49:34 +0000
Message-ID: <78127.c586553721@nixpkgs.nixlore.dev>
In-Reply-To: <78127@nixpkgs.nixlore.dev>
References: <78127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78127#issuecomment-586553721
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-install without internet... is very strange. I wouldn't even bother doing that.

But if we have internet, we can prefetch git before evaluating configuration. Just like we prefetch Nix before building system.

Since this issue is not yet resolved for minimal image, I'll leave it open.
