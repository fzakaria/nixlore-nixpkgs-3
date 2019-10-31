From: "Deluvi" <Deluvi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fails for projects with no dependencies in Cargo.toml
Date: Thu, 31 Oct 2019 20:09:07 +0000
Message-ID: <22737.c548547949@nixpkgs.nixlore.dev>
In-Reply-To: <22737@nixpkgs.nixlore.dev>
References: <22737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22737#issuecomment-548547949
X-GitHub-Login: Deluvi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just tested on the sample hello world that Cargo provides with `cargo init`, `buildRustPackage` was able to perform the build just fine. This has probably been fixed at some point.
