From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Succeeding pythonPackages opencv & netcdf4 not in binary cache
Date: Mon, 28 Nov 2016 09:31:43 +0000
Message-ID: <20764.c263223481@nixpkgs.nixlore.dev>
In-Reply-To: <20764@nixpkgs.nixlore.dev>
References: <20764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20764#issuecomment-263223481
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Also, how are you going to work with the packages then? `nix-shell` will work because it won't write to the store, but you cannot use `python.withPackages` unless you have the env built already on the other machine.)
