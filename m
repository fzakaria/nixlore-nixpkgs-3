From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Tue, 05 Jun 2018 16:27:08 +0000
Message-ID: <41165.c394774028@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-394774028
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: As for the maintenance burden: The UI module is written in a way so that it is minimally invasive and the [patch](https://github.com/aszlig/nixpkgs/blob/c818a12bf7a5c113b9d01ef6c7cd137558dae51c/pkgs/applications/virtualization/qemu-test/nixos-test-ui.patch) that integrates it into QEMU is also not very complicated.
