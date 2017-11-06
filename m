From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the state of idrisPackages.*?
Date: Mon, 06 Nov 2017 16:37:36 +0000
Message-ID: <26014.c342206624@nixpkgs.nixlore.dev>
In-Reply-To: <26014@nixpkgs.nixlore.dev>
References: <26014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26014#issuecomment-342206624
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq I have a first draft of a refactored implementation now that you can try if you like. It is modelled more closely on how haskellPackages works but still quite a bit different. It is my first bigger nix project so would be glad to hear comments on the design.

https://github.com/mpickering/nixpkgs/commit/de2725a46373d5fd9faea82560d45a8092024c51
