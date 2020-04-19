From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Sun, 19 Apr 2020 17:38:52 +0000
Message-ID: <68702.c616192146@nixpkgs.nixlore.dev>
In-Reply-To: <68702@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#issuecomment-616192146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think it does not matter if we have one `buildRustPackage` more in nixpkgs. We depend on this and a replacement needs to be implemented before we can abandon `buildRustPackage`. There is a solution coming up that might work for us soon: https://github.com/kolloch/crate2nix See also this thread: https://github.com/kolloch/crate2nix/issues/102
