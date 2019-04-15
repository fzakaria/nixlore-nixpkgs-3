From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy304: dead link (again)
Date: Mon, 15 Apr 2019 19:30:53 +0000
Message-ID: <59354.c483386589@nixpkgs.nixlore.dev>
In-Reply-To: <59354@nixpkgs.nixlore.dev>
References: <59354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59354#issuecomment-483386589
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my inactivity. I have created a branch https://github.com/baracoder/nixpkgs/tree/nvidia304patchfix
 which fixes the build ( `linuxPackages_4_14.nvidia_x11_legacy304` builds) but I can not test if it really works as my card is not compatible with this version.
Btw as I understand we are only interested in one patch from that archive, so would it make sense to copy the file over to nixpkgs?
