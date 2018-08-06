From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.04.14 -> 4.15.2018.08.03
Date: Mon, 06 Aug 2018 04:08:26 +0000
Message-ID: <44533.c410583359@nixpkgs.nixlore.dev>
In-Reply-To: <44533@nixpkgs.nixlore.dev>
References: <44533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44533#issuecomment-410583359
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would seem that somehow `bison` isn't detected somehow.
Is there a way to ensure `bison` in installed and in the build inputs (if applicable) then?
I tried the usual way like you would in `stdenv.mkDerivation` with putting it into the top inputs and and build inputs, but that didn't work for the kernel module.
Is there a specific way we do this for kernel modules with `buildLinux`?
