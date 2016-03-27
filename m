From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bower2nix generates the wrong hash
Date: Sun, 27 Mar 2016 10:15:23 +0000
Message-ID: <8912.c202031970@nixpkgs.nixlore.dev>
In-Reply-To: <8912@nixpkgs.nixlore.dev>
References: <8912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8912#issuecomment-202031970
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further investigation it seems to be because of some symlinks in the `tipsy` package. I think it was fixed by commit b7155460719ba2c8b0b276fad3fdd22441eac9f9 (@rbvermaa).
