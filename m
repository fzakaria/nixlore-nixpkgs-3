From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gateone: Fix python packages reference
Date: Thu, 26 Nov 2015 23:48:15 +0000
Message-ID: <11293.c160006771@nixpkgs.nixlore.dev>
In-Reply-To: <11293@nixpkgs.nixlore.dev>
References: <11293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11293#issuecomment-160006771
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why Travis is failing with the same error. The fix works on my machine with: `nix-env -iA pythonPackages.gateone`
