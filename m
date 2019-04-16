From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy304: dead link (again)
Date: Tue, 16 Apr 2019 08:02:50 +0000
Message-ID: <59354.c483554926@nixpkgs.nixlore.dev>
In-Reply-To: <59354@nixpkgs.nixlore.dev>
References: <59354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59354#issuecomment-483554926
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baracoder wrote:
> I have created a branch https://github.com/baracoder/nixpkgs/tree/nvidia304patchfix
> which fixes the build ( `linuxPackages_4_14.nvidia_x11_legacy304` builds) but I can not test if it really works as my card is not compatible with this version.

Thanks for the patch.
I've rebased it on `19.03` and attempted a build, but it seems to fail.
Here's the build log: https://paste.gnugen.ch/raw/eTVL
