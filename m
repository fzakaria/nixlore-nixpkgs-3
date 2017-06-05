From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: Fix python import error
Date: Mon, 05 Jun 2017 13:11:23 +0000
Message-ID: <26375.c306183628@nixpkgs.nixlore.dev>
In-Reply-To: <26375@nixpkgs.nixlore.dev>
References: <26375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26375#issuecomment-306183628
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@midchildan ah, right, that's because `--set` needs to be used without a separator. 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh#L7
