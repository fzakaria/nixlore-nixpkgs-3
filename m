From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails with recent nightly Cargo
Date: Thu, 06 Jun 2019 07:04:18 +0000
Message-ID: <61618.c499375254@nixpkgs.nixlore.dev>
In-Reply-To: <61618@nixpkgs.nixlore.dev>
References: <61618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61618#issuecomment-499375254
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should have been fixed by https://github.com/rust-lang/cargo/pull/6940, but it seems to be only a partial fix, as /homeless-shelter/.cargo/.package-cache is still looked up.
