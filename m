From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest-flake8: 1.0.0 -> 1.0.1
Date: Wed, 02 May 2018 11:59:03 +0000
Message-ID: <39815.c385953616@nixpkgs.nixlore.dev>
In-Reply-To: <39815@nixpkgs.nixlore.dev>
References: <39815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39815#issuecomment-385953616
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were at least two recent commits which disabled checks because they need pytest-flake8. These should be reverted.

- [x] 7808216f7b61496688bde4e97f42eb3b12eeb723
- [x] b6567229a2a43e20ff2de0189382e20135b53dd6
