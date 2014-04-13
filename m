From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos opengl: add s2tc to mesa drivers by default
Date: Sun, 13 Apr 2014 20:01:58 +0000
Message-ID: <2200.c40317988@nixpkgs.nixlore.dev>
In-Reply-To: <2200@nixpkgs.nixlore.dev>
References: <2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2200#issuecomment-40317988
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried with xonotic. Running it with current setup I get "ERROR: Texture compression is required but not supported.". Adding s2tc to LD_LIBRARY_PATH makes the error go away.

By the way, I think we should keep s3tc as an option, for users that want the best quality and are not bothered by the license.
