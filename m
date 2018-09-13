From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: use closureInfo to load hashes and closure sizes into the Nix DB
Date: Thu, 13 Sep 2018 05:44:45 +0000
Message-ID: <46592.c420890550@nixpkgs.nixlore.dev>
In-Reply-To: <46592@nixpkgs.nixlore.dev>
References: <46592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46592#issuecomment-420890550
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized that `closureInfo` is only available for nix language version at least `5`.
