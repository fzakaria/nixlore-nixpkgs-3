From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not install both opencv-python and gym
Date: Tue, 10 Dec 2019 18:25:06 +0000
Message-ID: <75428.c564167259@nixpkgs.nixlore.dev>
In-Reply-To: <75428@nixpkgs.nixlore.dev>
References: <75428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75428#issuecomment-564167259
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-shell -p "python3.withPackages(ps: with ps; [ gym opencv4 pip ])"  --run "python3 -c 'import gym; import cv2'"` functions fine on master.
