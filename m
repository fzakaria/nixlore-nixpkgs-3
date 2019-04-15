From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less: add configuration assertions
Date: Mon, 15 Apr 2019 20:46:08 +0000
Message-ID: <59517.c483411704@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517#issuecomment-483411704
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the `mkForce` point is a good one upon second thought. Ah and yeah the `script` and `ExecStart` options I didn't check.

If people really want to see more such assertions, I wouldn't mind seeing a small RFC for this that lists advantages/disadvantages and such.
