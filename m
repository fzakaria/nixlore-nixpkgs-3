From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitAndTools.git-bug: 0.4.0 -> 0.5.0
Date: Fri, 03 May 2019 14:48:28 +0000
Message-ID: <60677.r233510789@nixpkgs.nixlore.dev>
In-Reply-To: <60677@nixpkgs.nixlore.dev>
References: <60677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60677#pullrequestreview-233510789
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like git-bug vendorizes its dependencies, hence `./deps.nix` is not needed, would you mind removing it? besides that, LGTM
