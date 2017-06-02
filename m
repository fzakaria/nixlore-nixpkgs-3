From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: Added extraEmulators option to chroot env.
Date: Fri, 02 Jun 2017 15:15:20 +0000
Message-ID: <26190.c305817546@nixpkgs.nixlore.dev>
In-Reply-To: <26190@nixpkgs.nixlore.dev>
References: <26190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26190#issuecomment-305817546
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An `extraPkgs` option would add extra packages...but where? Looking at buildFHSUserEnv there's targetPkgs and multiPkgs. In this case, `extraPkgs` will be added to both so it is less relevant.
