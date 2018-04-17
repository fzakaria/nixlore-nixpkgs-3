From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: expose control socket
Date: Tue, 17 Apr 2018 15:14:20 +0000
Message-ID: <37827.c382029963@nixpkgs.nixlore.dev>
In-Reply-To: <37827@nixpkgs.nixlore.dev>
References: <37827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37827#issuecomment-382029963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess in order to create `/run/tor` in `preStart`, we'd need `PermissionsStartOnly = true`.
