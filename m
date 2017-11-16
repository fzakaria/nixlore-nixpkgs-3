From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Structured maintainers
Date: Thu, 16 Nov 2017 13:26:26 +0000
Message-ID: <31739.c344921885@nixpkgs.nixlore.dev>
In-Reply-To: <31739@nixpkgs.nixlore.dev>
References: <31739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31739#issuecomment-344921885
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would very much prefer to only have that!

My reasoning for implementing a flag is based on:
1. This structured data is very useful for the RFCs 19&21 to ping the correct maintainers.
2. I assumed that hydra depends on `pkgs.my_pkg.meta.maintainers` to be a list of email addresses.

Having a flag will allows us to get to use this data before support is added to Hydra.
