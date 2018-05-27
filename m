From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document distributed builds and add test case
Date: Sun, 27 May 2018 09:46:03 +0000
Message-ID: <24914.c392318543@nixpkgs.nixlore.dev>
In-Reply-To: <24914@nixpkgs.nixlore.dev>
References: <24914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24914#issuecomment-392318543
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you trying to build ? can you try to build with `-vvvvvv` ?
For example, nixos-tests need `supportedFeatures=[ "kvm" "nixos-test"]` otherwise nix will silently ignore the builders.
