From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a python package without adding it to PYTHONPATH
Date: Tue, 21 Mar 2017 12:47:47 +0000
Message-ID: <11423.c288067781@nixpkgs.nixlore.dev>
In-Reply-To: <11423@nixpkgs.nixlore.dev>
References: <11423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11423#issuecomment-288067781
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I think we should get rid of the setup hook and use Nix explicitly to state whether a package provides Python modules or not. 

- We could maybe use multiple outputs here.
