From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package set: normalize all attribute names
Date: Fri, 12 Apr 2019 13:23:59 +0000
Message-ID: <49691.c482572895@nixpkgs.nixlore.dev>
In-Reply-To: <49691@nixpkgs.nixlore.dev>
References: <49691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49691#issuecomment-482572895
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the 19.03 release I would like to work on this in an automated fashion to see how far it goes. Having normalized names would allow tools such as https://github.com/t184256/nixpkgs-python-importer and https://github.com/nix-community/nixpkgs-pytools to get the package name correct and in general not force users to guess on the name of a python package. @FRidh do you have suggestions on how this should be approached? Right now I am considering an adhoc approach manual/https://github.com/Mic92/pythonix to read the derivation names.
