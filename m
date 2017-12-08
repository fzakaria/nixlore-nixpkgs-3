From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.3.9 -> 0.4.4
Date: Fri, 08 Dec 2017 20:36:04 +0000
Message-ID: <32468.c350365695@nixpkgs.nixlore.dev>
In-Reply-To: <32468@nixpkgs.nixlore.dev>
References: <32468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32468#issuecomment-350365695
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are welcome! See https://nixos.org/nixpkgs/manual/#ssec-qt-applications:
> Call your application expression using libsForQt5.callPackage instead of callPackage. Import dependencies unqualified, i.e., qtbase not qt5.qtbase. Do not import a package set such as qt5 or libsForQt5.
