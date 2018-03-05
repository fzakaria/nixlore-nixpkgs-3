From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Mon, 05 Mar 2018 07:15:54 +0000
Message-ID: <36108.c370329679@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370329679
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaik it is merged regularly, i.e. when about as many jobs fail in the [staging jobset](https://hydra.nixos.org/jobset/nixpkgs/staging) as there are failing jobs in the [trunk jobset](https://hydra.nixos.org/jobset/nixpkgs/trunk). You'd have to cherry-pick some more commits if you want to use this btw, e.g. the one concerning pytest-mock.
