From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.34pre -> 0.91
Date: Sun, 10 Dec 2017 10:42:26 +0000
Message-ID: <28950.c350539289@nixpkgs.nixlore.dev>
In-Reply-To: <28950@nixpkgs.nixlore.dev>
References: <28950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28950#issuecomment-350539289
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the sandboxed and Hydra builds because the package attempts to download files during the build: https://hydra.nixos.org/build/65599152
