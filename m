From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Remove Java 7 and Java 9, bootstrap JDK 10 via JDK 10
Date: Sun, 01 Apr 2018 01:04:04 +0000
Message-ID: <38097.c377734796@nixpkgs.nixlore.dev>
In-Reply-To: <38097@nixpkgs.nixlore.dev>
References: <38097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38097#issuecomment-377734796
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice `http://tarballs.nixos.org/openjdk/2018-03-31/{8,10}/{x86_64,i686}-linux.tar.xz` now exist. You probably want to use the `name` attribute to `fetchurl` to avoid changing all the downstream hashes.
