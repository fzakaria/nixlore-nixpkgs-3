From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rift-wm: 0.8.5 -> 0.9.5
Date: Sun, 27 Dec 2026 13:26:47 +0000
Message-ID: <595960.c8121414603@nixpkgs.nixlore.dev>
In-Reply-To: <595960@nixpkgs.nixlore.dev>
References: <595960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595960#issuecomment-8121414603
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently rift needs `sandbox = false` in nix.conf to pass tests, but that is fine because Hydra also set sandbox to false.
