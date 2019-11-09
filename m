From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Reworking test infrastructure
Date: Sat, 09 Nov 2019 01:07:01 +0000
Message-ID: <18142.c552048832@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142#issuecomment-552048832
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of `meta.tests` we have `passthru.tests` now.

https://github.com/NixOS/nixpkgs/pull/44439
https://github.com/NixOS/nix/issues/2532#issuecomment-487411058

The testing situation has also changed lastly. Module tests have been rewritten in Python. Package tests are possible now.

https://github.com/NixOS/nixpkgs/issues/73076

@ericsagnes can you create individual issues or PRs for the changes that are still missing?
