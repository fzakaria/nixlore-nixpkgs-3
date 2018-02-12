From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yokadi: init at 1.1.1
Date: Mon, 12 Feb 2018 19:53:37 +0000
Message-ID: <34900.c365042028@nixpkgs.nixlore.dev>
In-Reply-To: <34900@nixpkgs.nixlore.dev>
References: <34900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34900#issuecomment-365042028
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.001s

Please specify an appropriate `checkPhase`. If no tests are implement, please set `doCheck = false` and add a comment stating why they are disabled.
