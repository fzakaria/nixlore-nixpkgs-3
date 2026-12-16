From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:10:41 +0000
Message-ID: <567389.c7782531958@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-7782531958
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216191041.71fYDfKihdFDlndp33j9i9wsntSwU4mud3HliLYJshs@z>

A test for… what? A test for things actually getting moved is nonsense… That the installer continues to work? See all the VM tests under `nixosTests.installer` (which I have run, see the OP) - and me asking the owner of this code about any tests I may've missed. An example of the generated configs before & after, and a diff between them, was also provided here: https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-5940628727
