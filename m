From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brcmfmac broken with kernel 4.14 (nixos)
Date: Tue, 08 May 2018 09:52:47 +0000
Message-ID: <37758.c387349055@nixpkgs.nixlore.dev>
In-Reply-To: <37758@nixpkgs.nixlore.dev>
References: <37758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37758#issuecomment-387349055
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an instance of https://bugzilla.kernel.org/show_bug.cgi?id=198359 . Linux-firmware needs to be downgraded for these wireless adapters until it is fixed.
