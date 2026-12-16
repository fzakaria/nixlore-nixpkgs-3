From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] libsoup_3: 3.8.1 -> 3.8.2
Date: Wed, 16 Dec 2026 14:45:41 +0000
Message-ID: <603217.r6373500112@nixpkgs.nixlore.dev>
In-Reply-To: <603217@nixpkgs.nixlore.dev>
References: <603217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603217#pullrequestreview-6373500112
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216144541.kYODODhsz6LkkeXFC_ZjK6TEmTBqXbC1jgDVMn0IBt8@z>

Approved.

- Change should be acceptable for the release
- After rebasing on the merge base between `release-26.11` and `staging-26.11` (58783916956033374705897fdee2b5c3d3a6cb02 at the time of writing):
  - Built on platform:
    - `x86_64-linux` — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
    - `aarch64-linux` — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
    - `aarch64-darwin` — `libsoup_3`, `libshumate`
  - Tested basic functionality of `gnome-maps` on `x86_64-linux`: parts that use libsoup

Reviewed-by: thunze <thunze@users.noreply.github.com>
