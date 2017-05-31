From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild does not cache the expressions tarball, making nixos hard to use on without internet or on slow/intermittent connections
Date: Wed, 31 May 2017 14:10:35 +0000
Message-ID: <26149.c305198583@nixpkgs.nixlore.dev>
In-Reply-To: <26149@nixpkgs.nixlore.dev>
References: <26149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26149#issuecomment-305198583
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixos-rebuild switch` without `--upgrade` will use the locally cached expressions tarball.
