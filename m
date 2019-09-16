From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: init at 0.2.51
Date: Mon, 16 Sep 2019 08:59:26 +0000
Message-ID: <67722.c531694375@nixpkgs.nixlore.dev>
In-Reply-To: <67722@nixpkgs.nixlore.dev>
References: <67722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67722#issuecomment-531694375
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a patch to support macOS builds, if you want to merge it:

https://github.com/Ma27/nixpkgs/compare/package-wasm-bindgen-cli...B4dM4n:wasm-bindgen-cli-darwin

Also note, when building the package I got a `cargoSha256` mismatch. Not sure what changed, but the old `cargoSha256 = "0a7w99az4yqlzi6nh0hyrpalvps6nzc5cbzgrimf1vg7kh16plxr"` is not working anymore.
