From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Sun, 19 Jan 2020 20:08:17 +0000
Message-ID: <77834.c576041514@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-576041514
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli that should be fine for headless NixOS but won’t work on headless Ubuntu using Nix. As a general rule, I think a derivation should function regardless of system configuration if possible, so I’m leaning towards a fix that brings in CUDA
