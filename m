From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: buildPyPIPackage and generated data
Date: Wed, 03 May 2017 06:18:01 +0000
Message-ID: <16005.c298831061@nixpkgs.nixlore.dev>
In-Reply-To: <16005@nixpkgs.nixlore.dev>
References: <16005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16005#issuecomment-298831061
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the way forward is an update script that updates `pname`, `version`, and `sha256` in Nix expressions, so I am closing this.
