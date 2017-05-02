From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt 5.7 / qt-installer-framework: Init at 2.0.3
Date: Tue, 02 May 2017 17:40:41 +0000
Message-ID: <23620.c298707459@nixpkgs.nixlore.dev>
In-Reply-To: <23620@nixpkgs.nixlore.dev>
References: <23620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23620#issuecomment-298707459
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am building a foxit-reader nix build. That would use it and is the primary case why I want qt-installer be part of nixpkgs. The outcome of the qt-installer package should be to deliver five or so binaries. These should be able to extract the foxit-reader package (which is not a tarball but an "Installer" in a weird package format.) Starting the binaries should be test enough, though...
