From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Sat, 02 May 2020 11:44:43 +0000
Message-ID: <86284.c622940813@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-622940813
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now running nix-build '<nixpkgs>' -A octaveFull --check, as based on the docs I assume that's what is required here. Will mention the results when it's finished.

I think the intention was just to try to debug what dependency is it you override that triggers a rebuild of octave.

Anyway I'm glad that overlay helped you :). I'm closing as I see this as resolved.
