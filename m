From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] glib-networking: clean up & add installed tests
Date: Tue, 03 Sep 2019 02:47:18 +0000
Message-ID: <67957.c527283244@nixpkgs.nixlore.dev>
In-Reply-To: <67957@nixpkgs.nixlore.dev>
References: <67957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67957#issuecomment-527283244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > checked that nothing relies on the dependencies formerly propagated (nix-review?)
> 
> Hmm, maybe we can use `staging-next` for this smile
> Thinking it's low likelihood.

Yeah looking through the reverse dependencies there do not seem to be any obvious issues.
