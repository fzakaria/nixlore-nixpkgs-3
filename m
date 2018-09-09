From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.libusb1: Fix darwin build
Date: Sun, 09 Sep 2018 19:58:57 +0000
Message-ID: <46440.c419740861@nixpkgs.nixlore.dev>
In-Reply-To: <46440@nixpkgs.nixlore.dev>
References: <46440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46440#issuecomment-419740861
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

let's try again, maybe it's some non-deterministic error
@GrahamcOfBorg build python27Packages.libusb1 python36Packages.libusb1
