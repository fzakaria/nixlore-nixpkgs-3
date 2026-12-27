From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mujoco: fix linking with libsimulate.a
Date: Sun, 27 Dec 2026 12:22:45 +0000
Message-ID: <608006.c8120209052@nixpkgs.nixlore.dev>
In-Reply-To: <608006@nixpkgs.nixlore.dev>
References: <608006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608006#issuecomment-8120209052
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed builds seem to be caused by moviepy failure, which is already on nixos/unstable. See https://hydra.nixos.org/build/358827002.
