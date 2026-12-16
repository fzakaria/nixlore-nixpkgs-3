From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] libsoup_3: 3.8.1 -> 3.8.2
Date: Wed, 16 Dec 2026 15:16:27 +0000
Message-ID: <603230.c7775677046@nixpkgs.nixlore.dev>
In-Reply-To: <603230@nixpkgs.nixlore.dev>
References: <603230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603230#issuecomment-7775677046
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216151627.qZaaOI5N823WcoPT4SOUXVO_04RVstkZbnlZuu5XbLE@z>

- After rebasing on the merge base between `release-26.05` and `staging-26.05` (1051872b4cda28b0bc81284b1811076b37ef45e0 at the time of writing) with 0a9b91ada8b107bd48674fdea4670468f232b67f cherry-picked:
  - Built on platform:
    - `x86_64-linux` — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
    - `aarch64-linux` — `libsoup_3`, `gvfs`, `libshumate`, `gnome-maps`
    - `aarch64-darwin` — `libsoup_3`, `libshumate`
  - Tested basic functionality of `gnome-maps` on `x86_64-linux`: parts that use libsoup
