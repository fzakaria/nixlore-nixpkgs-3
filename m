From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] vscode-extensions.ms-python.python: 2019.6.24221 -> 2019.8.29288
Date: Thu, 15 Aug 2019 12:21:06 +0000
Message-ID: <66501.c521621848@nixpkgs.nixlore.dev>
In-Reply-To: <66501@nixpkgs.nixlore.dev>
References: <66501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66501#issuecomment-521621848
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not quite a problem here, but turns out there exist `ms-vscode.cpptools` and `ms-python.python`. I'd expect both to be under same namespace, probably even just `vscode-extensions.microsoft.{cpptools,python}`
