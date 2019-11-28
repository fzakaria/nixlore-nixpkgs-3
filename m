From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ws4py: disabling for python2
Date: Thu, 28 Nov 2019 08:04:46 +0000
Message-ID: <74444.c559384342@nixpkgs.nixlore.dev>
In-Reply-To: <74444@nixpkgs.nixlore.dev>
References: <74444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74444#issuecomment-559384342
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer: specifically this https://github.com/NixOS/nixpkgs/pull/73927#issuecomment-557947927 from the PR mentioned in the first message.

Edit: so, the intention is to be a bit graceful about the py2 versions. one could of course also leave it and let the message from cherrypy, once deprecated for 2.7, propagate, but eh. I thought explicitness could be nice.
