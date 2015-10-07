From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Wed, 07 Oct 2015 10:25:18 +0000
Message-ID: <10250.c146145671@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146145671
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good. Could you put appnope and gnureadline in separate commits following the contributors guide.
http://hydra.nixos.org/build/26614434/download/1/nixpkgs/manual.html#idm139961959517936

Also, `appnope` needs a `disabled = !stdenv.isDarwin`.
