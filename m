From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [pkg-request] julia: upgrade stable from 0.4.6 to 0.5.0
Date: Fri, 25 Nov 2016 14:04:03 +0000
Message-ID: <20714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20714
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It has been a while since julia 0.5.0 is stable (2 months now). Julia git cannot be used because of the "-dev" added to the version number that leads to bug like this in Compat: https://github.com/JuliaLang/Compat.jl/issues/241

I've checked out julia-git to 3c9d75391c72d7c32eea75ff187ce77b2d5effc8 and it does work (except for #19472 that needs LD_LIBRARY_PATH to be fixed)

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20714
