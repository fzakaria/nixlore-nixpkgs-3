From: "jefdaj" <jefdaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] r-modules: update CRAN, add Bioconductor data packages
Date: Thu, 24 Mar 2016 21:54:07 +0000
Message-ID: <14144.c201042349@nixpkgs.nixlore.dev>
In-Reply-To: <14144@nixpkgs.nixlore.dev>
References: <14144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14144#issuecomment-201042349
X-GitHub-Login: jefdaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! @peti, I committed some changes to `default.nix` that should fix a lot of them. It's just some native build inputs, plus some packages marked broken/unbroken by the script. I only built ~100 of the 1300 broken packages before my machine crashed, but they all worked so that's good right?
