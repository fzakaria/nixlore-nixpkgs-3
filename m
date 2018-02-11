From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.i3ipc: init at 1.4.0
Date: Sun, 11 Feb 2018 11:36:38 +0000
Message-ID: <34835.c364744863@nixpkgs.nixlore.dev>
In-Reply-To: <34835@nixpkgs.nixlore.dev>
References: <34835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34835#issuecomment-364744863
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran 0 tests in 0.000s

Please set `doCheck = false` and add a comment why they are disabled. I think we would need to run an X server to run the tests.
