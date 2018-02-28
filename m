From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcllib: 1.18 -> 1.19
Date: Wed, 28 Feb 2018 17:37:26 +0000
Message-ID: <36046.c369319083@nixpkgs.nixlore.dev>
In-Reply-To: <36046@nixpkgs.nixlore.dev>
References: <36046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36046#issuecomment-369319083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36046&attempt_id=3e9c8e9b-a909-4ed2-bb5c-5a712cd1d054)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/tcldocstrip: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/pt: interpreter directive changed from "/usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/page: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/nnslog: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/nnsd: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/nns: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19/bin/dtplite: interpreter directive changed from " /usr/bin/env tclsh" to "/nix/store/39k90lmf0bmg81vpas281xf048g6bbfz-tcl-8.6.6/bin/tclsh"
checking for references to /build in /nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19...
/nix/store/jc6y8ghmqnp7w7gjl2fxjadrmg50phx3-tcllib-1.19
```
