From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: 1.7 -> 1.8
Date: Thu, 09 Nov 2017 14:22:29 +0000
Message-ID: <31392.c343168839@nixpkgs.nixlore.dev>
In-Reply-To: <31392@nixpkgs.nixlore.dev>
References: <31392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31392#issuecomment-343168839
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko I am not sure adding `autoreconfHook` here would address the general question of configure scripts becoming invalid after some patch have been applied. If we want to re-generate the `configure.sh` script systematically for all packages, adding the hook to every single derivation does not seem to be an appropriate approach.
