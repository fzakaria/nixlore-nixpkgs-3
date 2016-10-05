From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esqueleto does not compile
Date: Wed, 05 Oct 2016 14:31:55 +0000
Message-ID: <19247.c251692063@nixpkgs.nixlore.dev>
In-Reply-To: <19247@nixpkgs.nixlore.dev>
References: <19247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19247#issuecomment-251692063
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prowdsponsor/esqueleto#137 links to two PRs: https://github.com/prowdsponsor/esqueleto/issues/149 and https://github.com/prowdsponsor/esqueleto/issues/150 which might fix the issue. @meteficha is maintainer and would ideally look at the PRs. Barring that, I'm not sure what the nixy solution is here. The packaging of Haskell has changed in 16.09. For my project odftestserver, which uses esqueleto, I'm sticking to using the 16.03 of nixpkgs branch for now.
