From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Thu, 18 Aug 2016 15:55:16 +0000
Message-ID: <17749.c240768873@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240768873
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar I can't think of any issues with the updated proposal. I've tested some Python environments and there I didn't encounter any issues (and I wouldn't expect that either). 

Can you squash some of the commits? And update in the Python docs under `buildPythonPackage` the part about `wrapPythonPrograms`. Putting in the `wrapPython` Nix expression a couple of lines what the preamble is for would be nice as well.
