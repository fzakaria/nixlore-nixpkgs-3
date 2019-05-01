From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: cargo-vendor upgrade broke cargoSha256 hashes
Date: Wed, 01 May 2019 21:29:51 +0000
Message-ID: <60668.c488437670@nixpkgs.nixlore.dev>
In-Reply-To: <60668@nixpkgs.nixlore.dev>
References: <60668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60668#issuecomment-488437670
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed something similar on macOS in https://github.com/NixOS/nixpkgs/pull/60561. Could some recent change have caused this? Perhaps https://github.com/NixOS/nixpkgs/pull/57017 ?
