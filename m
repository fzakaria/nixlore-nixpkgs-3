From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gateone: needs tornado_4
Date: Mon, 03 Dec 2018 14:58:19 +0000
Message-ID: <51435.c443738897@nixpkgs.nixlore.dev>
In-Reply-To: <51435@nixpkgs.nixlore.dev>
References: <51435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51435#issuecomment-443738897
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is actually an executable... Not sure who'd use gateone as a library.

In that case, this should be moved out of `python-modules` and should use `buildPythonApplication` instead of `buildPythonPackage`.
