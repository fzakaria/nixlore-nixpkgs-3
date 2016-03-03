From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Django: minor security update (to 1.9.3 and 1.8.10)
Date: Thu, 03 Mar 2016 19:47:59 +0000
Message-ID: <13616.c191932307@nixpkgs.nixlore.dev>
In-Reply-To: <13616@nixpkgs.nixlore.dev>
References: <13616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13616#issuecomment-191932307
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me, builds fine (`pkgs/top-level/release-python.nix` builds fine on my hydra instance also).

Should those be back-ported to `release-15.9` or do we only have those security-fix versions pop in `16.3`?
