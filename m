From: "mgeisler" <mgeisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Fri, 24 Aug 2018 14:46:22 +0000
Message-ID: <45497.c415781681@nixpkgs.nixlore.dev>
In-Reply-To: <45497@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#issuecomment-415781681
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if it is used as an executable or as a library in pantsbuild? 

@Mic92, I looked it up and Pants do use PEX as a Python library.

So I guess that means that I should not be moving from `buildPythonPackage` to `buildPythonApplication` like I originally thought?
