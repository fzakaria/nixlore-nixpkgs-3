From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsStable: don't throw with incompatible kernels
Date: Thu, 26 Sep 2019 10:04:05 +0000
Message-ID: <69400.c535434157@nixpkgs.nixlore.dev>
In-Reply-To: <69400@nixpkgs.nixlore.dev>
References: <69400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69400#issuecomment-535434157
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does replacing the `throw` with setting `meta.broken` work/improve ux?
