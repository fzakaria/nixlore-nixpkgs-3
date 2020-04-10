From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencl-clhpp: fix install directory
Date: Fri, 10 Apr 2020 18:32:33 +0000
Message-ID: <84924.c612159913@nixpkgs.nixlore.dev>
In-Reply-To: <84924@nixpkgs.nixlore.dev>
References: <84924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84924#issuecomment-612159913
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

arrayfire, forge, and ethminer are all broken on master.  On master, they fail instantly because this package's headers are in the wrong spot; in this PR, they fail much later on due to other issues.
