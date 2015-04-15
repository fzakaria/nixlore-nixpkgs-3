From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildPythonPackage overriding.
Date: Wed, 15 Apr 2015 15:07:28 +0000
Message-ID: <7381.c93437994@nixpkgs.nixlore.dev>
In-Reply-To: <7381@nixpkgs.nixlore.dev>
References: <7381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7381#issuecomment-93437994
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I think I misunderstood the intention here: you want to be able to override the _output_ of `buildPythonPackage` while I thought you wanted to be able to override the `buildPythonPackage` function itself (which is useful to e.g. add a different setuptools).

Sorry for the extra work!
