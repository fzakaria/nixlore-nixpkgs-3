From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Wed, 30 Apr 2014 19:53:15 +0000
Message-ID: <1903.c41842162@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903#issuecomment-41842162
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's how i use it in one of my projects: https://gist.github.com/offlinehacker/0639613e23f508aa1572

Run it with: `pypi2nix --enabled-envs python27 --verbose --extra test,develop . generated.nix`
