From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails due to ipfs reinitialization
Date: Wed, 24 May 2017 18:53:49 +0000
Message-ID: <26069.c303818191@nixpkgs.nixlore.dev>
In-Reply-To: <26069@nixpkgs.nixlore.dev>
References: <26069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26069#issuecomment-303818191
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed by #25782. The solution is to manually migrate the data (see [release notes](https://github.com/NixOS/nixpkgs/commit/df8a7d956d491eab0321319511b8ae4e808ff9c8#diff-ca92d8c04b70cab44f3b2d91f0dbd9c1R71)) or set `system.stateVersion = "17.03"`.
