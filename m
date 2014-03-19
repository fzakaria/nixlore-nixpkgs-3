From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ATS updates
Date: Wed, 19 Mar 2014 21:27:59 +0000
Message-ID: <1866.c38109164@nixpkgs.nixlore.dev>
In-Reply-To: <1866@nixpkgs.nixlore.dev>
References: <1866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1866#issuecomment-38109164
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looks good, but:
- I see no reference to ats in all-packages.nix (at least on master), and
- set platforms so Hydra builds binaries (and checks for failures).
