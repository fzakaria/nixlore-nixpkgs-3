From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Fix Darwin build
Date: Fri, 27 Mar 2015 15:35:14 +0000
Message-ID: <7023.c86977326@nixpkgs.nixlore.dev>
In-Reply-To: <7023@nixpkgs.nixlore.dev>
References: <7023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7023#issuecomment-86977326
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed stdenv.cc.cc.isClang related build failure by switching to stdenv.isDarwin for now.
