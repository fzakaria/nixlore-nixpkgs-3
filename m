From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectm: adopt, Qt{4->5}, {2->3}1.3, patch rpath, clean-up closure
Date: Sat, 14 Mar 2020 18:57:03 +0000
Message-ID: <82427.c599121326@nixpkgs.nixlore.dev>
In-Reply-To: <82427@nixpkgs.nixlore.dev>
References: <82427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82427#issuecomment-599121326
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This break `clementine` which is currently building fine on master:
https://hydra.nixos.org/job/nixpkgs/trunk/clementine.x86_64-linux

@GrahamcOfBorg build clementine
