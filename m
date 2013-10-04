From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge NixOS into Nixpkgs
Date: Fri, 04 Oct 2013 12:18:11 +0000
Message-ID: <1041.c25694433@nixpkgs.nixlore.dev>
In-Reply-To: <1041@nixpkgs.nixlore.dev>
References: <1041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1041#issuecomment-25694433
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the downsides:
- The sizes of nixpkgs vs. nixos is on the order of 10:1 and I don't think it would decrease much in future, rather the other way.
- I think you can get the combination in your work tree in two commands. First git-checkout the whole tree for the "nixpkgs version", and then git-checkout the nixos subtree for the "nixos version".
