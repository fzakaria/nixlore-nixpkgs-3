From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Sun, 25 May 2014 20:31:21 +0000
Message-ID: <2050.c44144728@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-44144728
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasons were described above; shortly: the upstream (font)config changes incompatibly, e.g. now with 2.11 bump. With common config it's probably impossible to support packages that were linked against both versions (not speaking of nixpkgs on other distros where /etc is completely out of control).
