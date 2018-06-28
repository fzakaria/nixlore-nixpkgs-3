From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.cheroot is broken due to missing dependencies in unstable
Date: Thu, 28 Jun 2018 07:39:05 +0000
Message-ID: <42715.c400942156@nixpkgs.nixlore.dev>
In-Reply-To: <42715@nixpkgs.nixlore.dev>
References: <42715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42715#issuecomment-400942156
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do it in the `postPatch`, that is the preferred place for file changes.
