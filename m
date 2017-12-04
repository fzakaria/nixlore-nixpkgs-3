From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmTools: support specifying multiple repositories
Date: Mon, 04 Dec 2017 19:31:18 +0000
Message-ID: <32320.c349078729@nixpkgs.nixlore.dev>
In-Reply-To: <32320@nixpkgs.nixlore.dev>
References: <32320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32320#issuecomment-349078729
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @therealpxc @bhipple 

I was actually looking at this during the weekend, because I also want to build an RPM for on CentOS. If I understood the code correctly, it uses import from derivation to build the package list. I think we could write a script that merges the xml files and wrap that in a Nix function.
