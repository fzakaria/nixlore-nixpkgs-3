From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nyx: init at 2.0.4
Date: Sat, 07 Jul 2018 10:10:42 +0000
Message-ID: <43139.r135200148@nixpkgs.nixlore.dev>
In-Reply-To: <43139@nixpkgs.nixlore.dev>
References: <43139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43139#pullrequestreview-135200148
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nyx is an appllication and should not live under `pythonPackages`. You should also use `buildPythonApplication`.
