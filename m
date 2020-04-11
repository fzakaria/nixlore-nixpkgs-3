From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 11 Apr 2020 11:43:51 +0000
Message-ID: <84139.c612401433@nixpkgs.nixlore.dev>
In-Reply-To: <84139@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#issuecomment-612401433
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I remember `workDir` is only useful in combination with the `shell` runner, which I have no experience with. So from my point of view we can also drop the `workDir` option if nobody has a usecase for it.
