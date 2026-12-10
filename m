From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] bulwark: 1.14.2 -> 1.22.1, nixos/bulwark: remove default policies and refer to upstream; update upstream config references, bulwark-plugins: add missing plugins from extension store, bulwark-plugins: update
Date: Thu, 10 Dec 2026 07:03:19 +0000
Message-ID: <574920.c7578122746@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-7578122746
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210070319.OmhH-BluJ90TQI-NYeTkLQA2mU_4EY3dUpQ4CrcXMNc@z>

Because Bulwark needs it to sign plugins. But I see that it might not always be necessary, e.g. when you have no plugins.
