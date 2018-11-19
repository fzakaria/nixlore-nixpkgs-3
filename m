From: "bts" <bts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: add 0.20
Date: Mon, 19 Nov 2018 14:38:26 +0000
Message-ID: <50642.c439914132@nixpkgs.nixlore.dev>
In-Reply-To: <50642@nixpkgs.nixlore.dev>
References: <50642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50642#issuecomment-439914132
X-GitHub-Login: bts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `isl_0_12` and `isl_0_15` due to the lack of dependent packages and upgraded `isl` to use `isl_0_20` by default. I tried bumping the isl dependency from `isl_0_17` to `isl_0_20` in `gcc8` but this failed to build, so I left all of the gccs alone.
