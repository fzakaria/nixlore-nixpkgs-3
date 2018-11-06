From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: broken darwin build
Date: Tue, 06 Nov 2018 14:48:47 +0000
Message-ID: <49693.c436278338@nixpkgs.nixlore.dev>
In-Reply-To: <49693@nixpkgs.nixlore.dev>
References: <49693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49693#issuecomment-436278338
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think disabling tests is the solution. I get these linking problems when running tests of work-related Rust projects as well. This seems to have surfaced since the upgrade to Rust 1.30. Interestingly enough I get the same errors with Rust from Mozilla's nix overlay. But I can't find anything in the Rust bug tracker.
