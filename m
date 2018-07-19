From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi can result in 404 CURL errors
Date: Thu, 19 Jul 2018 07:09:49 +0000
Message-ID: <43721.c406177359@nixpkgs.nixlore.dev>
In-Reply-To: <43721@nixpkgs.nixlore.dev>
References: <43721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43721#issuecomment-406177359
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant for the drv itself. Did you mean `fetchPypi` or the entire drv? Or did you mean all drvs should be using pname now? Or only for `buildPythonApplication` and `buildPythonPackage`?
