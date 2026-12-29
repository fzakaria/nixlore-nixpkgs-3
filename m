From: "flerouwu" <flerouwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel: fix build failure with cuda
Date: Tue, 29 Dec 2026 08:26:11 +0000
Message-ID: <595959.c8179419830@nixpkgs.nixlore.dev>
In-Reply-To: <595959@nixpkgs.nixlore.dev>
References: <595959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595959#issuecomment-8179419830
X-GitHub-Login: flerouwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `master`.

@ethancedwards8 How are you building? I can't replicate with the following command on a local checkout:
```bash
nix build --impure --expr '(import ./. { config = { allowUnfree = true; cudaSupport = true; }; }).sdrangel'
```
