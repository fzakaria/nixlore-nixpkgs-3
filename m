From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Use callPackage where possible
Date: Tue, 15 Sep 2015 06:38:10 +0000
Message-ID: <9869.c140295348@nixpkgs.nixlore.dev>
In-Reply-To: <9869@nixpkgs.nixlore.dev>
References: <9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9869#issuecomment-140295348
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Identical copies? I can't see anything like that in the diff (looked at occurrences of `pixman` and `squid`).

In `xorg`, why did you use `callPackagesWith pkgs` instead of `callPackages`?
