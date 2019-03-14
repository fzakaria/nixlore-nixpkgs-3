From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weboob: fix build
Date: Thu, 14 Mar 2019 01:03:46 +0000
Message-ID: <57555.c472664102@nixpkgs.nixlore.dev>
In-Reply-To: <57555@nixpkgs.nixlore.dev>
References: <57555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57555#issuecomment-472664102
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Btw, we should also remove that google_api_python_client_python27 from the expression and instead conditionally override the package on Python 2 from within python-packages.nix.

What do you mean by conditionally overriding from `python-packages.nix`?
I know you don't mean adding an older version :smile:
