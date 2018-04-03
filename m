From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.face_recognition: 1.2.1 -> 1.2.2
Date: Tue, 03 Apr 2018 09:26:06 +0000
Message-ID: <38361.c378186990@nixpkgs.nixlore.dev>
In-Reply-To: <38361@nixpkgs.nixlore.dev>
References: <38361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38361#issuecomment-378186990
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda that's not the problem. When running `nix-build -A pythonPackages.dlib` the build fails right now locally and on hydra: https://hydra.nixos.org/build/72222721
