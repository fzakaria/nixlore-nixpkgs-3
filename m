From: "georgewhewell" <georgewhewell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 21:39:16 +0000
Message-ID: <21437.c269386377@nixpkgs.nixlore.dev>
In-Reply-To: <21437@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#issuecomment-269386377
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, tests check that lib works correctly on currently platform but also whether nix packaging has broken anything. in this case it seems to be the latter as full suite passes when run outside of nix. turning off tests would mean there is no warning when other functionality is broken by future changes to nixpkgs
