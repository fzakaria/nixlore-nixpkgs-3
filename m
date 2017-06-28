From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_4: 4.0.0 -> 4.0.1
Date: Wed, 28 Jun 2017 13:19:27 +0000
Message-ID: <26905.c311657446@nixpkgs.nixlore.dev>
In-Reply-To: <26905@nixpkgs.nixlore.dev>
References: <26905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26905#issuecomment-311657446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doc seems just for 3.9.x -> 4.0.0 update.  No need to finish nox-review; it would be thousands of packages just on `x86_64-linux`.  Trying to build Darwin stdenv would actually give some confidence bump, but I'll chance a merge if noone volunteers for that soon.  (Hydra's rebuilding staging heavily ATM and I'd prefer to wait until the next iteration anyway.)
