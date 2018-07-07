From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkShell: add builder
Date: Sat, 07 Jul 2018 09:35:35 +0000
Message-ID: <30975.c403202751@nixpkgs.nixlore.dev>
In-Reply-To: <30975@nixpkgs.nixlore.dev>
References: <30975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30975#issuecomment-403202751
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How should `mkShell` be used in comparison to higher order shell functions like `haskell.lib.buildStackProject` or `pythonPackages.buildPythonApplication` that already set things up relevant to stack or python build environment? Could potentially `mkShell` be used to eventually compose a stack and python environment together in case you're working with Python and Haskell at the same time?
