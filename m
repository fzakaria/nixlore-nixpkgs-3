From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: 2.067.1 -> 2.070.2
Date: Thu, 12 May 2016 10:11:46 +0000
Message-ID: <15256.c218715577@nixpkgs.nixlore.dev>
In-Reply-To: <15256@nixpkgs.nixlore.dev>
References: <15256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15256#issuecomment-218715577
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When it's needed, we could just make the bootstrapping chain deeper, e.g. add a second step building the new version "with itself" (the same version).
