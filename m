From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchPypi can result in 404 CURL errors
Date: Thu, 19 Jul 2018 06:07:46 +0000
Message-ID: <43721.c406165136@nixpkgs.nixlore.dev>
In-Reply-To: <43721@nixpkgs.nixlore.dev>
References: <43721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43721#issuecomment-406165136
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Btw, what is the difference between using `pname` and `name` for the derivation? It appears to do the same thing for `buildPythonApplication` at least. I've begun to rely on the existence of a derivation's name when overriding them for other things.
