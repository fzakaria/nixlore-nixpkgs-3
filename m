From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchBower: fold arg in all-packages into the nix file
Date: Wed, 09 Jan 2019 20:41:12 +0000
Message-ID: <21906.r190929004@nixpkgs.nixlore.dev>
In-Reply-To: <21906@nixpkgs.nixlore.dev>
References: <21906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21906#pullrequestreview-190929004
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For python applications we always pass `pythonPackages` and it seems to be well accepted. It would make sense to do the same with `nodePackages`

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
