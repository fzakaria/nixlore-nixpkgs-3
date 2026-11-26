From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Thu, 26 Nov 2026 21:14:52 +0000
Message-ID: <574920.c7203536511@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7203536511
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126211452.WG-qNsYAwuMWqqcOY_RGAAX4CE695sjpVIuj_cRwv_4@z>

I need to investigate why themes in `/var/lib/bulwark/admin/` cannot be deleted during pre-start.
