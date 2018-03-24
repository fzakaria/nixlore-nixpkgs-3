From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos:release-18.03: build failure of nixpkgs.qt5.qtwebengine.x86_64-linux
Date: Sat, 24 Mar 2018 13:18:33 +0000
Message-ID: <37311.c375888776@nixpkgs.nixlore.dev>
In-Reply-To: <37311@nixpkgs.nixlore.dev>
References: <37311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37311#issuecomment-375888776
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's missing dependency between some of the make targets (upstream), so it fails based on your luck (and available parallelism).
