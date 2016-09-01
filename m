From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Thu, 01 Sep 2016 16:21:13 +0000
Message-ID: <18194.c244132696@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-244132696
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not through django. I don't see any dependency on `gdal` with `nix-store -q --tree /nix/store/kp1niba7h662rks42icplrdsjxzbzqdp-python2.7-ansible-2.1.1.0`
