From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs repo is getting unreasonably large
Date: Fri, 18 Sep 2015 11:25:06 +0000
Message-ID: <9907.c141422690@nixpkgs.nixlore.dev>
In-Reply-To: <9907@nixpkgs.nixlore.dev>
References: <9907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9907#issuecomment-141422690
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More on the shallow clones: you can have also `git clone --depth 1000` or something and choose just the master and release-15.09 branches. With recent git versions you're supposed to even be able to push and pull normally with such a setup.
