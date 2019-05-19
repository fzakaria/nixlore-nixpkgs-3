From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub allows hash and content specified to diverge
Date: Sun, 19 May 2019 08:37:14 +0000
Message-ID: <61690.c493738005@nixpkgs.nixlore.dev>
In-Reply-To: <61690@nixpkgs.nixlore.dev>
References: <61690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61690#issuecomment-493738005
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This true for (I think) all fetchers. `fetchFromGitHub` uses `fetchzip` when `fetchSubmodules` is false. Also see this issue, which has some discussions:

https://github.com/NixOS/nix/issues/969
