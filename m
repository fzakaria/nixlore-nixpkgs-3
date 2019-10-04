From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc doesn't cross-compile to AArch64 on 19.09
Date: Fri, 04 Oct 2019 15:11:02 +0000
Message-ID: <70406.c538438720@nixpkgs.nixlore.dev>
In-Reply-To: <70406@nixpkgs.nixlore.dev>
References: <70406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70406#issuecomment-538438720
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in https://github.com/NixOS/nixpkgs/commit/3fcc4441d7ab18d10694a3dce3c8644339bcaf9d, and it was backported in https://github.com/NixOS/nixpkgs/commit/2289446c6ec40a28be8a2b5b3e61bc91228cf40f. I think the issue is you are using ```19.09-beta``` which is a tag, but should be using the ```release-19.09``` branch in NixOS/nixpkgs or ```nixos-19.09``` branch in NixOS/nixpkgs-channels.
