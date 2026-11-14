From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bulwark: 1.14.2 -> 1.24.0, nixos/bulwark: update & improve module, add themes support, bulwark-plugins: add missing plugins from extension store, update
Date: Sat, 14 Nov 2026 10:43:47 +0000
Message-ID: <574920.c6876092123@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920#issuecomment-6876092123
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114104347.Da1vRRqGi8uLFn15GO5U9elMFCx7yp0uz5ZifECgZFQ@z>

@TheStachelfisch do I understand correctly that the key is used so the browser can verify the integrity of each plugin?
I just added the plugin-sandbox script, as well as the `build-store-worker.mjs` and `build-pst-worker.mjs`.
