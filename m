From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Refactor ~200 package from python-packages.nix -> python-modules
Date: Mon, 15 Oct 2018 22:13:46 +0000
Message-ID: <48471.c430032896@nixpkgs.nixlore.dev>
In-Reply-To: <48471@nixpkgs.nixlore.dev>
References: <48471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48471#issuecomment-430032896
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit does not attempt to update any packages. Only moving them to `python-modules`. I changed the fetch... to `fetchPypi` when possible so that we can update the packages easier in the future.
