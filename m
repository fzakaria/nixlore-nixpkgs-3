From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyoxigraph: merge definitions with oxigraph package
Date: Sun, 19 Jul 2026 15:23:51 +0000
Message-ID: <529198.c5016269824@nixpkgs.nixlore.dev>
In-Reply-To: <529198@nixpkgs.nixlore.dev>
References: <529198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529198#issuecomment-5016269824
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260719152351.0y8VgMFhQbcJdhpRvfNmhoxAdKs1cp-CuZxIjIezfXM@z>

Still builds. And diffoscope still shows no difference between oxigraph with and without this patch (only checked for x86_64-linux).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 529198`
Commit: `ef860512bbb2b0d864620c6bdf79e6b54e3fde02`

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- oxigraph
- python313Packages.pyoxigraph
- python314Packages.pyoxigraph

### `x86_64-linux`

  :white_check_mark: 3 packages built:

- oxigraph
- python313Packages.pyoxigraph
- python314Packages.pyoxigraph
