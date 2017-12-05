From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools: support specifying multiple repositories
Date: Tue, 05 Dec 2017 08:51:07 +0000
Message-ID: <32320.c349236752@nixpkgs.nixlore.dev>
In-Reply-To: <32320@nixpkgs.nixlore.dev>
References: <32320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32320#issuecomment-349236752
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option, but requiring more work, is having a maintainer script that parses the XML and creates JSON or a Nix expression listing per package its dependencies and source. We could create for each XML file such a file, and then use a fixed-point combinator to merge the "lists".
