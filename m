From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.24.0, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Wed, 16 Dec 2026 22:58:24 +0000
Message-ID: <574920.c7788534336@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7788534336
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216225824.vzZMdoC8loieLgd4LnVPhRhVjpssWLHLiXbLEzuDG3Q@z>

@ser Keys are now generated when they are not manually set. I just need to figure out how to generate ML-DSA-65 signatures for the plugins, fix something with the credentials and look into the license setup, v1.23.0 has.
