From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackagesFor: wireguard: respect supported kernel versions
Date: Thu, 09 Apr 2020 13:22:17 +0000
Message-ID: <76722.c611524968@nixpkgs.nixlore.dev>
In-Reply-To: <76722@nixpkgs.nixlore.dev>
References: <76722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76722#issuecomment-611524968
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported to 19.09 in 60c4ddb97fd5a730b93d759754c495e1fe8a3544. We just had a discussion in the Nix-channel on matrix.org where a user built their own 5.6 kernel on a 19.09-machine which broke eval when rebuilding the system with this kernel. I figured that a backport is fine here since we  support building kernels with custom sources.
