From: "rybern" <rybern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poretools: init at 0.6.0
Date: Wed, 16 Aug 2017 18:54:06 +0000
Message-ID: <28320.c322866061@nixpkgs.nixlore.dev>
In-Reply-To: <28320@nixpkgs.nixlore.dev>
References: <28320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28320#issuecomment-322866061
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The pythonPackages. prefix in the commit name is incorrect since this is not a Python library but just an application that happens to be written in Python.

Ok, this is exactly what I was wondering about. Currently I think the only way to reference it is with python27Packages.poretools, because it's in top-level/python-packages.nix. Is that wrong? If so how should it be? Or, is it just the commit message that's the issue?
