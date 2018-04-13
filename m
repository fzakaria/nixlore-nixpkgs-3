From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: 3.35 -> unstable
Date: Fri, 13 Apr 2018 13:36:22 +0000
Message-ID: <38738.c381137435@nixpkgs.nixlore.dev>
In-Reply-To: <38738@nixpkgs.nixlore.dev>
References: <38738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38738#issuecomment-381137435
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding keyring, maybe you can convince upstream to drop the `pytest-flake8` dependency (its build breaks on literally every major pytest upgrade).
You should however at least add a comment why tests are disabled.
