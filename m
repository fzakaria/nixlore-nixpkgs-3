From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/installer/cd-dvd/iso-image: Move config out of bash code
Date: Wed, 16 Dec 2026 19:52:33 +0000
Message-ID: <567389.c7783710781@nixpkgs.nixlore.dev>
In-Reply-To: <567389@nixpkgs.nixlore.dev>
References: <567389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-7783710781
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test for… what? A test for things actually getting moved is nonsense… That the installer continues to work? See all the VM tests under `nixosTests.installer` (which I have run, see the OP) - and me asking the owner of this code about any tests I may've missed. An example of the generated configs before & after, and a diff between them, was also provided here: [#567389 (comment)](https://github.com/NixOS/nixpkgs/pull/567389#issuecomment-5940628727)

Ok, fair enough. I'm just trying to understand your code. That's all
