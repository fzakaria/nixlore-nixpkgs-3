From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mal: init at 2018-03-01
Date: Sun, 08 Apr 2018 14:04:27 +0000
Message-ID: <36762.r110288528@nixpkgs.nixlore.dev>
In-Reply-To: <36762@nixpkgs.nixlore.dev>
References: <36762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36762#pullrequestreview-110288528
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`mal` is not a library and should therefore use `buildPythonApplication` and be moved out of `pythonPackages`.
