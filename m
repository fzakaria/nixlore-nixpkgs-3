From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i openshift # no derivations - on non NixOS system (ubuntu 16.04 LTS)
Date: Wed, 01 May 2019 10:53:27 +0000
Message-ID: <60609.c488255897@nixpkgs.nixlore.dev>
In-Reply-To: <60609@nixpkgs.nixlore.dev>
References: <60609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60609#issuecomment-488255897
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name of the package seems to be “openshift-origin”, therefore you should try `nix-env -i openshift-origin`, or better, use the attribute path: `nix-env -iA nixpkgs.openshift`.

Do you suggest that the package should be named “openshift” rather than “openshift-origin”?
