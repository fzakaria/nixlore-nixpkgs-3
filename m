From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ws4py: disabling for python2
Date: Sat, 30 Nov 2019 03:03:36 +0000
Message-ID: <74444.c559907614@nixpkgs.nixlore.dev>
In-Reply-To: <74444@nixpkgs.nixlore.dev>
References: <74444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74444#issuecomment-559907614
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer: There is no pressing reason, its just that cherrypy 17x, which is a dependency of the python 2.7 ws4py has been broken for a while, and the PR linked in the initial issue proposes to deprecate the old version. One of the first issues is that `black` is incompatible. I went a bit deeper, but there were more issues, that's why the proposal.
