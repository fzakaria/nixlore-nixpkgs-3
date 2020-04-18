From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lektor: JavaScript files (and maybe other "static" files) missing
Date: Sat, 18 Apr 2020 18:36:17 +0000
Message-ID: <85476.c615922967@nixpkgs.nixlore.dev>
In-Reply-To: <85476@nixpkgs.nixlore.dev>
References: <85476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85476#issuecomment-615922967
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@costrouc You could try using `nodePackages` https://nixos.org/nixpkgs/manual/#node.js . Sometimes `node2nix` is also used to produce sets separate from `nodePackages` (I guess, to pin specific versions?).
