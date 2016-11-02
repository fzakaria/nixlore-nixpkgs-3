From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] services: Add Interplanetary File System service - rebased
Date: Wed, 02 Nov 2016 20:24:48 +0000
Message-ID: <20087.c257987723@nixpkgs.nixlore.dev>
In-Reply-To: <20087@nixpkgs.nixlore.dev>
References: <20087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20087#issuecomment-257987723
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to make a small network of IPFS machines as part of the test suite, and disconnected from the main IPFS network, such that we can test IPFS in isolation?

For example of test cases, you can have a look at https://github.com/NixOS/nixpkgs/blob/release-16.09/nixos/tests/samba.nix
