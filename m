From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: The option `virtualisation.docker.storageDriver' is used but not defined.
Date: Fri, 11 Sep 2015 16:10:18 +0000
Message-ID: <9801.c139587597@nixpkgs.nixlore.dev>
In-Reply-To: <9801@nixpkgs.nixlore.dev>
References: <9801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9801#issuecomment-139587597
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just read the option documentation for virtualsation.docker.storageDriver, which explains that there is (deliberately) no default value for it.

IMHO, it would be more user friendly to use an assert. (Is it really no reasonable default value for this option? Not even a value that comes from another part of the nixos config?)

EDIT: typo.
