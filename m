From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-build Cargo.nix fails
Date: Sun, 07 Jul 2019 03:51:01 +0000
Message-ID: <57379.c508969400@nixpkgs.nixlore.dev>
In-Reply-To: <57379@nixpkgs.nixlore.dev>
References: <57379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57379#issuecomment-508969400
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this issue while trying to package the same crate. [This](https://github.com/samhug/nixos-overlay/tree/6e11e1a01d4f2ba61408494e1fde73e5dde891e7/pkgs/evcxr_jupyter) is what I came up with. The key for me was https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#handling-external-dependencies
