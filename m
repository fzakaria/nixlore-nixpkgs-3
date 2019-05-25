From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: extend PATH and LD_LIBRARY_PATH
Date: Sat, 25 May 2019 09:01:33 +0000
Message-ID: <62040.c495890636@nixpkgs.nixlore.dev>
In-Reply-To: <62040@nixpkgs.nixlore.dev>
References: <62040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62040#issuecomment-495890636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean that a `nix-shell` environment would also keep `PATH` unmodified unless the `--pure` flag is used.
