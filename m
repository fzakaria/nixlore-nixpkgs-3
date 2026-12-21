From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arcanist: 0-unstable-2026-07-19 -> 2026.27, add fgaz to maintainers
Date: Mon, 21 Dec 2026 19:47:05 +0000
Message-ID: <605591.c7924403791@nixpkgs.nixlore.dev>
In-Reply-To: <605591@nixpkgs.nixlore.dev>
References: <605591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605591#issuecomment-7924403791
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: Cannot build '/nix/store/py9pmkr38kkld3snvah3plxgqcj4v71r-arcanist.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9ljhq1wghyzmfvnk3xqvay6hy2qwrhsx-arcanist
       Last 9 log lines:
       > exporting https://we.phorgee.it/source/arcanist.git (rev refs/tags/2026.27) into /nix/store/9ljhq1wghyzmfvnk3xqvay6hy2qwrhsx-arcanist
       > Initialized empty Git repository in /nix/store/9ljhq1wghyzmfvnk3xqvay6hy2qwrhsx-arcanist/.git/
       > fatal: unable to access 'https://we.phorgee.it/source/arcanist.git/': Could not resolve host: we.phorgee.it
       > fatal: unable to access 'https://we.phorgee.it/source/arcanist.git/': Could not resolve host: we.phorgee.it
       > fatal: unable to access 'https://we.phorgee.it/source/arcanist.git/': Could not resolve host: we.phorgee.it
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > fatal: unable to access 'https://we.phorgee.it/source/arcanist.git/': Could not resolve host: we.phorgee.it
       > Unable to checkout refs/tags/2026.27 from https://we.phorgee.it/source/arcanist.git.
       For full logs, run:
         nix log /nix/store/py9pmkr38kkld3snvah3plxgqcj4v71r-arcanist.drv
error: Cannot build '/nix/store/yp2bmyfz1gynq8yccahhsfkm28pa0kgb-arcanist-2026.27.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/6sgh79c1sdka2bp648jyaqfncixskv0p-arcanist-2026.27
```
I'm failing to fetch this
