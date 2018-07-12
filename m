From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mesa: free up floating point textures (patents expired), 8.1.2 -> 8.1.4
Date: Thu, 12 Jul 2018 02:00:43 +0000
Message-ID: <43378.c404365517@nixpkgs.nixlore.dev>
In-Reply-To: <43378@nixpkgs.nixlore.dev>
References: <43378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43378#issuecomment-404365517
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did "1." - removed `eduarrrd` from packages, due to inactivity.

Did "2., 3." `mesa_drivers` reduced to alias of `mesa_noglu`. Because `grsec` == False.

Did mentioned by vcunat - freed up floating point textures in `mesa-darwin`.
