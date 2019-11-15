From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbis-open: init at 9.1.0
Date: Fri, 15 Nov 2019 06:01:00 +0000
Message-ID: <73282.c554225354@nixpkgs.nixlore.dev>
In-Reply-To: <73282@nixpkgs.nixlore.dev>
References: <73282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73282#issuecomment-554225354
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems this depends on `gencat` binary provided by `glibc`.
build is okay out of Nix because macOS has native `/usr/bin/gencat`.
