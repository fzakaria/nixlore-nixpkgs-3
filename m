From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Tue, 27 Nov 2012 23:26:59 +0000
Message-ID: <185.c10782581@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10782581
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In four packages we needed to add pythonPackages.setuptools as an additional buildInput. I'm afraid I don't understand what has changed here, or even how adding setuptools fixes the errors.

PyCurl builds after moving the preConfigure command into the installCommand, I suppose we lost preConfigure and postConfigure in 74d963c6, do we need them?
