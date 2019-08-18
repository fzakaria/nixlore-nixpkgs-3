From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Sun, 18 Aug 2019 11:39:30 +0000
Message-ID: <61142.c522314146@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-522314146
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can go ahead and try that, I think it's unlikely that this will happen and even more unlikely that it will see any significant community involvement.

Which tells you how much the community really cares about it.

Setting all `pythonPackages` to `python3Packages`, and then reverting the cases where it is not possible is the way forward. Assuming you've included all the `pythonPackages` that were there, then doing this effort for 159 packages is really not much work and won't cause much breakage either.
