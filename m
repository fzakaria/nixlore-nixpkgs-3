From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusb1: fix enableSystemd=false build
Date: Fri, 08 May 2020 04:49:08 +0000
Message-ID: <87200.c625628324@nixpkgs.nixlore.dev>
In-Reply-To: <87200@nixpkgs.nixlore.dev>
References: <87200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87200#issuecomment-625628324
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withStatic` is used in a different package set, e.g. `pkgsStatic.libusb1`.
