From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Thu, 22 Nov 2012 16:27:05 +0000
Message-ID: <185.c10639334@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10639334
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tnx for clearing it up to me.

next steps: 
- merge chaoflow/py/pdb and chaoflow/py/pth-create into python-pure
- remove --no-deps and create buildPythonPkgWithoutDeps builder which uses --no-deps
- check if mesa builds

would that be it to get this merged in?
