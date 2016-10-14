From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sakura from unstable channel: SIGSEGV on start
Date: Fri, 14 Oct 2016 07:27:54 +0000
Message-ID: <16584.c253728870@nixpkgs.nixlore.dev>
In-Reply-To: <16584@nixpkgs.nixlore.dev>
References: <16584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16584#issuecomment-253728870
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with the version in the latest 16.09 NixOS stable release. Solutions in related topic (https://github.com/NixOS/nixpkgs/issues/16327) not working either.

The last commit in stable is: https://github.com/NixOS/nixpkgs/commit/1d2e7bd803aa347f005ebf00bb8482d8a1071769

The last commit in unstable is 1 ahead: https://github.com/NixOS/nixpkgs/commit/21cf4641bfd628980fbd887fd067565f8717f2ad

## Technical details
- System: `16.09.741.354fd37 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.4`
- Nixpkgs version: `16.09.741.354fd37`
