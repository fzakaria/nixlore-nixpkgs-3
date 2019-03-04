From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Mon, 04 Mar 2019 08:31:00 +0000
Message-ID: <18530.c469162399@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-469162399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently for just `haskellPackages` the total extra cost will be larger than for the rest of NixPkgs.  Very quick estimate: **30&ndash;40 GB**, based on the `haskellPackages` subset of the list above (26 pkgs) and code from the other PR (which does not _split_ an output).
