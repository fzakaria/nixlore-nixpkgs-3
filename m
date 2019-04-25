From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 25 Apr 2019 20:54:34 +0000
Message-ID: <59179.c486834319@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-486834319
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No... Good point. It seems that the older versions don't work.
2.1 doesn't work because the password file has the wrong permissions and this version checks that - can we set permissions in the nix-store?
2.2 and 3.0 error with `sh: cannot set terminal process group (-1): Inappropriate ioctl for device` so I don't think it's the modules fault.
