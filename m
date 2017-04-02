From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add alacritty
Date: Sun, 02 Apr 2017 13:16:25 +0000
Message-ID: <21801.c290985768@nixpkgs.nixlore.dev>
In-Reply-To: <21801@nixpkgs.nixlore.dev>
References: <21801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21801#issuecomment-290985768
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trizinix Building that with the sandbox enabled, I got:

```
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future
    Updating git repository `https://github.com/jwilm/glutin`
warning: spurious network error (2 tries remaining): [12/-1] curl error: Couldn't resolve host 'github.com'

warning: spurious network error (1 tries remaining): [12/-1] curl error: Couldn't resolve host 'github.com'

error: failed to load source for a dependency on `glutin`

Caused by:
  Unable to update https://github.com/jwilm/glutin?rev=cc64178d39a1fa06b2c5403117e5e0ef24deeac4#cc64178d

Caused by:
  failed to fetch into /tmp/nix-build-alacritty-0.1.0.drv-0/deps/git/db/glutin-2b5ecc80feb2e4c5

```
