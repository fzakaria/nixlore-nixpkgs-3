From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.0.3 -> 3.0.4
Date: Tue, 03 Mar 2020 02:17:08 +0000
Message-ID: <81537.c593730971@nixpkgs.nixlore.dev>
In-Reply-To: <81537@nixpkgs.nixlore.dev>
References: <81537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81537#issuecomment-593730971
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@das-g Thanks for following-up and providing the nixpkgs-review output.

I was aware of the python-mapnik issue which I believe is due to a recent update to mapnik version 3.0.23. I was planning to file a separate PR for python-mapnik which incorporates upstream commits, including the one that addresses the build issue with mapnik 3.0.23. I believe that update should also address the python27Packages.tilestache issue.

As for mysql-workbench, it appears that build has been failing for unrelated reasons for a while:
https://hydra.nixos.org/build/113768418

Any suggestions before moving forward on this PR? Should I file the second PR for python-mapnik with a recommendation that this one should be merged first?
